extends Control

@export_file("*.tscn") var level_1_scene: String
@export_file("*.tscn") var level_2_scene: String

@onready var level_1_button: Button = $CanvasLayer/VBoxContainer/Level1Button
@onready var level_2_button: Button = $CanvasLayer/VBoxContainer/Level2Button
@onready var quit_button: Button = $CanvasLayer/VBoxContainer/QuitButton


func _ready() -> void:
	level_1_button.pressed.connect(func(): _load_level(level_1_scene))
	level_2_button.pressed.connect(func(): _load_level(level_2_scene))
	quit_button.pressed.connect(get_tree().quit)


func _load_level(scene_path: String) -> void:
	if scene_path.is_empty():
		print("No scene assigned for this button yet!")
		return
	get_tree().change_scene_to_file(scene_path)
