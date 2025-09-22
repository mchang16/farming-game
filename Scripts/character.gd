extends CharacterBody2D

@export var SPEED: float = 100.0
@export var starting_position = Vector2(0,1)
@export var animation_tree: AnimationTree
var input_direction: Vector2
# Lesson: AnimationNodeStateMachinePlayback is an object that provides control for a state machine created with an AnimationNodeStateMachine.
# You can retrieve this playback object from an AnimationTree node in your scene, and then use its methods to programmatically transition the state machine between different animation states using functions like travel()
var playback: AnimationNodeStateMachinePlayback
@onready var actionable_finder: Area2D = $Direction/ActionableFinder
@onready var inventory_ui = $Inventory_UI

var is_ui_active = false

func _ready():
	playback = animation_tree["parameters/playback"]
	Global.set_player_reference(self)

func _physics_process(delta: float) -> void:
	print("physics")
	print("paused", get_tree().paused)
	if(input_direction.length() > 0): 
		velocity = input_direction.normalized() * SPEED
	else: 
		velocity = velocity.move_toward(Vector2.ZERO, SPEED)
	
	move_and_slide()
	pick_new_state()
	update_animation_parameters(input_direction)
	
func _input(event: InputEvent):
	input_direction = Input.get_vector("move_left", "move_right", "move_up", "move_down")
	
	print("input", event)
	
# _input() will be called before GUI, _unhandled_input() after. In most cases when using GUI you better go with _unhandled_input().
func _unhandled_input(event: InputEvent):
	handle_dialogue()
	handle_inventory_open(event)
	

	
func update_animation_parameters(input: Vector2):
	if(input_direction == Vector2.ZERO):
		return
	
	# this setting the specific animation based on which direction
	animation_tree["parameters/Walk/blend_position"] = input
	animation_tree["parameters/Idle/blend_position"] = input

func pick_new_state():
	# this is setting state between Walk and Idle states, but not setting the specific animation
	if(velocity != Vector2.ZERO):
		playback.travel("Walk", false)
	else:
		playback.travel("Idle", false)
		
func handle_dialogue():
	if Input.is_action_just_pressed("spacebar"):
		var actionables = actionable_finder.get_overlapping_areas()
		
		if actionables.size() > 0 && actionables[0].has_method("action") && !is_ui_active :
			actionables[0].action()
			return

func handle_inventory_open(event):
	if Input.is_action_just_pressed("inventory"):
		inventory_ui.visible = !inventory_ui.visible
		get_tree().paused = !get_tree().paused
		
