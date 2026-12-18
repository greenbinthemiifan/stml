extends CanvasLayer

const BUTTON_SIZE = 58

func _ready():
	var root = Control.new()
	root.anchor_right = 1
	root.anchor_bottom = 1
	root.mouse_filter = Control.MOUSE_FILTER_PASS
	add_child(root)

	var directions = GridContainer.new()
	directions.columns = 3
	directions.anchor_top = 1
	directions.anchor_bottom = 1
	directions.margin_left = 14
	directions.margin_top = -200
	directions.margin_right = 200
	directions.margin_bottom = -14
	directions.add_constant_override("hseparation", 6)
	directions.add_constant_override("vseparation", 6)
	root.add_child(directions)

	_add_spacer(directions)
	_add_button(directions, "^", "ui_up")
	_add_spacer(directions)
	_add_button(directions, "<", "ui_left")
	_add_spacer(directions)
	_add_button(directions, ">", "ui_right")
	_add_spacer(directions)
	_add_button(directions, "v", "ui_down")
	_add_spacer(directions)

	var jump = _make_button("JUMP", "ui_accept")
	jump.anchor_left = 1
	jump.anchor_top = 1
	jump.anchor_right = 1
	jump.anchor_bottom = 1
	jump.margin_left = -108
	jump.margin_top = -92
	jump.margin_right = -14
	jump.margin_bottom = -14
	root.add_child(jump)

func _add_spacer(grid):
	var spacer = Control.new()
	spacer.rect_min_size = Vector2(BUTTON_SIZE, BUTTON_SIZE)
	spacer.mouse_filter = Control.MOUSE_FILTER_IGNORE
	grid.add_child(spacer)

func _add_button(grid, label, action):
	var button = _make_button(label, action)
	button.rect_min_size = Vector2(BUTTON_SIZE, BUTTON_SIZE)
	grid.add_child(button)

func _make_button(label, action):
	var button = Button.new()
	button.text = label
	button.focus_mode = Control.FOCUS_NONE
	button.mouse_filter = Control.MOUSE_FILTER_STOP
	button.add_color_override("font_color", Color(1, 1, 1, 0.95))
	button.add_stylebox_override("normal", _stylebox(Color(0.04, 0.08, 0.16, 0.58)))
	button.add_stylebox_override("hover", _stylebox(Color(0.08, 0.18, 0.32, 0.72)))
	button.add_stylebox_override("pressed", _stylebox(Color(0.1, 0.35, 0.62, 0.82)))
	button.connect("button_down", self, "_press_action", [action])
	button.connect("button_up", self, "_release_action", [action])
	return button

func _stylebox(color):
	var style = StyleBoxFlat.new()
	style.bg_color = color
	style.border_color = Color(1, 1, 1, 0.55)
	style.set_border_width_all(2)
	style.set_corner_radius_all(12)
	return style

func _press_action(action):
	Input.action_press(action)

func _release_action(action):
	Input.action_release(action)
