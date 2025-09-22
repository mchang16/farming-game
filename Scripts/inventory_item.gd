@tool
extends Node2D

@export var item_type =  ""
@export var item_name = ""
@export var item_effect = ""
@export var item_texture: AtlasTexture

@onready var sprite = $Sprite2D

var scene_path = "res://Scenes/inventory_item.tscn"

func _ready() -> void:
	sprite.texture = item_texture
	# execute code only in game
	if not Engine.is_editor_hint():
		sprite.texture = item_texture
		

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Engine.is_editor_hint():
		sprite.texture = item_texture
