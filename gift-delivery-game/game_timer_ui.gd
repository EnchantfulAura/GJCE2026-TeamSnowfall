extends CanvasLayer

@export var starting_time: float = 60.0
@export_file("*.tscn") var main_menu_scene: String

@onready var timer: Timer = $CountdownTimer
@onready var label: Label = $TimerLabel
@onready var game_over_panel: ColorRect = $GameOverPanel
@onready var restart_button: Button = $GameOverPanel/VBoxContainer/RestartButton
@onready var menu_button: Button = $GameOverPanel/VBoxContainer/MenuButton


func _ready() -> void:
	game_over_panel.hide()
	get_tree().paused = false
	
	restart_button.pressed.connect(_on_restart_pressed)
	menu_button.pressed.connect(_on_menu_pressed)
	
	timer.wait_time = starting_time
	timer.one_shot = true
	timer.timeout.connect(_on_timer_timeout)
	timer.start()


func _process(_delta: float) -> void:
	var time_left := ceili(timer.time_left)
	label.text = "%02d:%02d" % [time_left / 60, time_left % 60]


func _on_timer_timeout() -> void:
	set_process(false)
	label.text = "00:00"
	game_over_panel.show()
	get_tree().paused = true


func _on_restart_pressed() -> void:
	get_tree().paused = false
	get_tree().reload_current_scene()


func _on_menu_pressed() -> void:
	get_tree().paused = false
	if main_menu_scene.is_empty():
		print("No main menu scene assigned!")
		return
	get_tree().change_scene_to_file(main_menu_scene)
