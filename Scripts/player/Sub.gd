extends CharacterBody2D

@export var speed : float = 1000.0
@export var friction : float = 10.0
@export var secondsBetweenSonar = 1
@export var sonar : PackedScene

func _physics_process(delta: float) -> void:
	handleMovement(delta)

	move_and_slide()



func handleMovement(delta : float) -> void:

	var direction : Vector2 = Vector2.ZERO;

	# handle up down
	if Input.is_action_pressed("down"):
		direction += Vector2.DOWN
		
	else: if Input.is_action_pressed("up"):
		direction += Vector2.UP
	
	# handle left right
	if Input.is_action_pressed("left"):
		direction += Vector2.LEFT
	else: if Input.is_action_pressed("right"):
		direction += Vector2.RIGHT
	
	velocity += direction.normalized() * speed * delta * 10

	if (direction == Vector2.ZERO):
		velocity = velocity.lerp(Vector2.ZERO, friction * delta)
