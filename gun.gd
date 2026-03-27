extends Node2D

const BULLET = preload("uid://b5bboedwaaomy")
@export var shots_per_sec:float = 4
var last_shot:float = 0
var tween:Tween
const tween_mag:float = 10


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_pressed("click"):
		var t := Time.get_ticks_msec() - last_shot
		if t >= 1000 / shots_per_sec:
			shoot()
			last_shot = Time.get_ticks_msec()

func shoot():
	tween = create_tween()
	var dir := get_viewport().get_mouse_position() - global_position
	var t:float = min(.2,.5/shots_per_sec)
	#tween.set_ease(Tween.EASE_OUT).set_parallel(true).tween_property($ColorRect, "scale", Vector2.ONE * 0.7, t/2)
	tween.tween_property($ColorRect, "position", Vector2(-20,-20) + dir.normalized() * -tween_mag, t)
	tween.set_ease(Tween.EASE_IN_OUT).set_parallel(false).tween_property($ColorRect, "position", Vector2(-20,-20), t)
	#tween.set_parallel(true).tween_property($ColorRect, "scale", Vector2.ONE, t/2)
	var b := BULLET.instantiate()
	b.global_position = global_position
	b.rotation = dir.angle()
	get_tree().current_scene.add_child(b)
