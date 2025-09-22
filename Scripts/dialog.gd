extends MarginContainer

@onready var label = $MarginContainer/Text
@onready var timer = $Timer

const MAX_WIDTH = 256

var text = ""
var letter_index = 0

var letter_time = 0.03
var space_time = 0.06
var punctuation_time = 0.2

@onready var current_resource = DialogueResource
@onready var current_line: DialogueLine:
	set(value):
		if value:
			current_line = value
			apply_dialogue_line()
		else:
			# The dialogue has finished so close the balloon
			queue_free()
	get:
		return current_line

@export var dialogue_start: String = "start" 
@onready var dialogue_label = $MarginContainer/DialogueLabel




func start(dialogue_resource: DialogueResource, dialogue_start: String):
	self.show()
	current_resource = dialogue_resource
	current_line = await dialogue_resource.get_next_dialogue_line(dialogue_start)
	

func apply_dialogue_line():
	
	


#signal finished_displaying()

#func display_text(text_to_display: String ):
	#text = text_to_display
	#label.text = text_to_display
	#
#func display_letter():
	#label.text = text[letter_index]
	#
	#letter_index += 1
	#if letter_index >= text.length():
		#finished_displaying.emit()
		#return
	
