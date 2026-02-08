extends RigidBody2D

@export var ACCELERATION = 1
@export var FRICTION = 0.5
@export var BRAKE_FRICTION = 1;
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	physics_material_override.friction = FRICTION;
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var accelerate = Input.get_axis("Brake", "Accelerate")
	var turn = Input.get_axis("TurnLeft", "TurnRight")

	# get the direction we are facing so we can apply this is a unit vector 
	var direction = Vector2.RIGHT.rotated(rotation);
	var frictionCurr = FRICTION;
	if accelerate > 0:
		apply_force(direction * ACCELERATION * delta)
	elif accelerate < 0:
		physics_material_override.friction = BRAKE_FRICTION
		# implement braking by increasing the friction!
	else:
		physics_material_override.friction = FRICTION


func _integrate_forces(state: PhysicsDirectBodyState2D) -> void:
	var accelerate = Input.get_axis("Brake", "Accelerate")
	var turn = Input.get_axis("TurnLeft", "TurnRight")

	# get the direction we are facing so we can apply this is a unit vector 
	var direction = Vector2.RIGHT.rotated(rotation);
	var frictionCurr = FRICTION;
	if accelerate > 0:
		apply_force(state.linear_velocity * ACCELERATION)
	elif accelerate < 0:
		physics_material_override.friction = BRAKE_FRICTION
		# implement braking by increasing the friction!
	else:
		physics_material_override.friction = FRICTION


