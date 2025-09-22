extends Node

var player: Node = null
var inventory = []


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	inventory.resize(30)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func add_item():
	pass
	
func remove_item():
	pass
	
func increase_inventory_size():
	pass

func set_player_reference(player_reference):
	player = player_reference
	
