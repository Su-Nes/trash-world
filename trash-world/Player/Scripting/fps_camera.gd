extends Node3D

class_name FPSCamera


@onready var camera_holder: Node3D = $CameraHolder/CameraTarget

func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED

func _process(delta: float) -> void:
	handle_mouse_movement(delta)
	
var mouse_input : Vector2
func _input(event):
	if event is InputEventMouseMotion:
		mouse_input = event.screen_relative
	
func handle_mouse_movement(delta: float):
	rotate_y(deg_to_rad(-mouse_input.x * PlayerParameters.player_camera_sensitivity * delta))
	var inverted = -1.0 if PlayerParameters.player_camera_inverted else 1.0
	
	camera_holder.rotate_x(deg_to_rad(-mouse_input.y * PlayerParameters.player_camera_sensitivity * delta) * inverted)
	
	mouse_input = Vector2.ZERO
