extends Node3D

class_name CameraBob


@export_category("Bobbing")
@export var AMPLITUDE_H: float = .1
@export var AMPLITUDE_V: float = .1
@export var SPEED_MULT: float = 1

@export_category("Jumping")
@export var JUMP_DISTANCE: float = .1
@export var JUMP_CURVE: Curve
@export var JUMP_TIME_MULT: float = 1

@export_category("Landing")
@export var LAND_DISTANCE: float = .1
@export var LAND_CURVE: Curve
@export var LAND_TIME_MULT: float = 1

var bob_vector: Vector3
var jump_vector: Vector3
var land_vector: Vector3

func _ready() -> void:
	pass # Replace with function body.
	
func _physics_process(_delta: float) -> void:
	handle_camera_position()

var bob_timer = 0.0
func bob(velocity: float):
	if velocity <= .1:
		bob_vector = lerp(bob_vector, Vector3.ZERO, .1)
	
	bob_timer += velocity * SPEED_MULT * get_physics_process_delta_time()
	
	var pos_h := cos(bob_timer * .5) * AMPLITUDE_H
	var pos_v := cos(bob_timer) * AMPLITUDE_V
	
	bob_vector = Vector3(pos_h, pos_v, 0)
	
var jump_timer := 0.0
func jump():
	jump_timer = 0
	
	while jump_timer < 1.0:
		jump_timer += get_process_delta_time() * JUMP_TIME_MULT
		await get_tree().process_frame
		
var land_timer := 0.0
func land():
	land_timer = 0
	
	while land_timer < 1.0:
		land_timer += get_process_delta_time() * LAND_TIME_MULT
		await get_tree().process_frame
		
func handle_camera_position():
	if jump_timer < 1.0:
		jump_vector = lerp(jump_vector, Vector3(0, JUMP_CURVE.sample(jump_timer) * JUMP_DISTANCE, 0), .1)
	else:
		jump_vector = lerp(jump_vector, Vector3.ZERO, .1)
		
	land_vector = lerp(land_vector, Vector3(0, LAND_CURVE.sample(land_timer) * LAND_DISTANCE, 0), .1)

	position = bob_vector + jump_vector + land_vector
