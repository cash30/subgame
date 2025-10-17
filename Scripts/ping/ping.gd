extends Area2D
@export var pingSpeed = 300
@export var secondsUntillGone = 1
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	position.y += pingSpeed * delta
	scale.x += pingSpeed * delta / 100
	scale.y += pingSpeed * delta / 100
	secondsUntillGone -= 1 * delta
	if secondsUntillGone <= 0:
		queue_free()
		print("deleting ping")
	pass
