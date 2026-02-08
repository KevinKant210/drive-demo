extends CharacterBody2D


@export var ACC = 300.0
@export var JUMP_VELOCITY = -400.0
@export var BREAK_VELOCITY = 0.8
@export var TURN_SPEED = 90
@export var FRICTION = 0.9
@export var SPEEDLIMIT = 600.0
@export var TURN_RADIUS = 6.0
var isDrifting = false;
var direction = Vector2.ZERO


func _physics_process(delta: float) -> void:
	# Add the gravity.
	# TOPDOWN SO WE ARE ALWAYS ON THE FLOOR
	# if not is_on_floor():
	# 	velocity += get_gravity() * delta

	# Handle jump.
	var frictionActual = FRICTION
	var turnRate = TURN_RADIUS
	

	# Get the input angular_velocity and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var accelerate = Input.get_axis("Brake", "Accelerate")
	var turn = Input.get_axis("TurnLeft", "TurnRight")
	
	var accSum = ACC * delta;
	
	if accelerate > 0:
		velocity += Vector2.RIGHT.rotated(rotation) * ACC * delta * accelerate
	if accelerate < 0:
		frictionActual = 0.8
	# else:
	# 	velocity.y = move_toward(velocity.y * FRICTION, 0, accSum)

	var v2 = velocity.length_squared();
	var ac = v2/turnRate
	if (Input.is_action_pressed("Drift") and turn):
		# rotate the vehicle sideways, then increase friction to slide in the direction on a circle
		if !isDrifting:
			rotation += deg_to_rad(90) * turn
			isDrifting = true
		velocity += Vector2.RIGHT.rotated(rotation+deg_to_rad(90)) * ac * delta * turn 
	elif turn:
		# Implement centripetal accel
		velocity += Vector2.RIGHT.rotated(rotation + deg_to_rad(90)) * ac * delta * turn
		rotation = lerp_angle(rotation, velocity.angle(), 0.8)
	else:
		isDrifting = false;
	
	velocity *= frictionActual
	
	
	
	

	move_and_slide()
