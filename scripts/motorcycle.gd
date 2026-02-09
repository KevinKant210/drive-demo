extends CharacterBody2D


@export var ACC = 300.0
@export var JUMP_VELOCITY = -400.0
@export var BREAK_VELOCITY = 0.8
@export var TURN_SPEED = 90
@export var FRICTION = 0.9
@export var SPEEDLIMIT = 600.0
var direction = Vector2.ZERO


func _physics_process(delta: float) -> void:
	# Add the gravity.
	# TOPDOWN SO WE ARE ALWAYS ON THE FLOOR
	# if not is_on_floor():
	# 	velocity += get_gravity() * delta

	# Handle jump.
	var frictionActual = FRICTION
	var turnRate = TURN_SPEED
	if Input.is_action_pressed("Drift"):
		frictionActual = FRICTION * 0.5
	else:
		frictionActual = FRICTION
	

	# Get the input angular_velocity and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var accelerate = Input.get_axis("Brake", "Accelerate")
	var turn = Input.get_axis("TurnLeft", "TurnRight")
	
	var accSum = ACC * delta;
	
	if Input.is_action_pressed("Drift"):
		# We should make the car brake and also allow for rotation
		if turn:
		# rotate the bike 
			rotation += deg_to_rad(TURN_SPEED * turn * delta * 2)
	else:
		if turn:
			velocity += Vector2.RIGHT.rotated(rotation + deg_to_rad(90)) * turnRate * delta * turn
		if accelerate:
			velocity += Vector2.RIGHT.rotated(rotation) * ACC * delta * accelerate
		rotation += deg_to_rad(TURN_SPEED * turn * delta)
	# else:
	# 	velocity.y = move_toward(velocity.y * FRICTION, 0, accSum)


	
	velocity = lerp(velocity, Vector2.ZERO, frictionActual * delta)
	
	
	

	move_and_slide()
