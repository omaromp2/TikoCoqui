extends Control

const STORY_PATH := "res://story.json"

@onready var background: TextureRect = $Background
@onready var story_label: Label = $Panel/VBox/Story
@onready var choices: HBoxContainer = $Panel/VBox/Choices
@onready var listen: Button = $Listen

var story: Dictionary
var voice := ""
var narration := ""


func _ready() -> void:
	story = JSON.parse_string(FileAccess.get_file_as_string(STORY_PATH))
	var voices := DisplayServer.tts_get_voices_for_language("es")
	if not voices.is_empty():
		voice = voices[0]
	listen.visible = voice != ""
	listen.pressed.connect(speak)
	show_scene(story.start)


func show_scene(id: String) -> void:
	var scene: Dictionary = story.scenes[id]
	background.texture = load(scene.image)
	story_label.text = scene.text
	if scene.has("lesson"):
		story_label.text += "\n\n⭐ " + scene.lesson

	for child in choices.get_children():
		child.queue_free()
	var options: Array = scene.get("choices", [])
	if options.is_empty():
		options = [{"text": "Jugar otra vez", "next": story.start}]
	# Los niños que no leen escuchan también las opciones.
	narration = story_label.text
	for option in options:
		add_choice(option.text, option.next)
		narration += ". " + option.text
	speak()


func add_choice(text: String, next: String) -> void:
	var button := Button.new()
	button.text = text
	button.custom_minimum_size.y = 70
	button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	button.pressed.connect(show_scene.bind(next))
	choices.add_child(button)


func speak() -> void:
	if voice == "":
		return
	DisplayServer.tts_stop()
	DisplayServer.tts_speak(narration.replace("⭐", ""), voice)
