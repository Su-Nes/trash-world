extends State

class_name FallState


@onready var player_controller: CharacterBody3D = $"../.."
@onready var collision_shape_3d: CollisionShape3D = $"../../CollisionShape3D"

@export var CAMERA_BOB: CameraBob
@export var GRAVITY_MOD : float = 1.5
@export var AIR_SPEED : float = 4.5
@export var AIR_INERTIA : float = 2.5

var direction

#func enter():
	#state_machine.ANIMATOR.play("Glide")
	
# Get the gravity from the project settings to be synced with RigidBody nodes.
var gravity = ProjectSettings.get_setting("physics/3d/default_gravity")

func update(delta: float):
	# Add the gravity.
	if !player_controller.is_on_floor():
		player_controller.velocity.y -= gravity * GRAVITY_MOD * delta
	else:
		state_machine.change_state("idlestate")
		
	# Get the input direction and handle the movement/deceleration.
	var input_dir = Input.get_vector("left", "right", "forward", "backward")
	direction = (player_controller.transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
		
	handle_velocity(delta)
		
	
func handle_velocity(delta):
	player_controller.velocity.x = lerp(player_controller.velocity.x, direction.x * AIR_SPEED, delta * AIR_INERTIA)
	player_controller.velocity.z = lerp(player_controller.velocity.z, direction.z * AIR_SPEED, delta * AIR_INERTIA)
	
	player_controller.move_and_slide()
	
func exit():
	CAMERA_BOB.land()
