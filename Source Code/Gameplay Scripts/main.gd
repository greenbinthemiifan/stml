extends Node

const TouchControls = preload("res://Gameplay Scripts/touch_controls.gd")

func _ready():
	Input.set_mouse_mode(Input.MOUSE_MODE_HIDDEN)
	if OS.has_touchscreen_ui():
		add_child(TouchControls.new())

func _process(delta):
	if Input.is_action_just_pressed("ui_full_screen"):
		OS.window_fullscreen = !OS.window_fullscreen
