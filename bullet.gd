extends RigidBody2D

const speed:float = 300

func _ready() -> void:
	linear_velocity = Vector2.RIGHT.rotated(rotation) * speed
	await get_tree().create_timer(2).timeout
	queue_free()
