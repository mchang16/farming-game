extends Area2D

@export var dialogue_resource = DialogueResource
@export var dialogue_start: String = "start" 
const MyDialogueBox = preload("res://Scenes/balloon.tscn")


func action() -> void:
	#DialogueManager.show_dialogue_balloon((load("res://Dialogue/main.dialogue")), dialogue_start)
	var box: Node = MyDialogueBox.instantiate()
	get_tree().current_scene.add_child(box)
	box.start((load("res://Dialogue/main.dialogue")), dialogue_start)
