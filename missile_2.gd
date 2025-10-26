extends RayCast3D

@export var speed : float = 50.0

#move projectile every frame
func _physics_process(delta: float) -> void:
	
	#global_basis * Vector3.FORWARD // direction our missile thinks is forward
	#  position += // add to our position
	# * speed * delta // multiply by our speed and delta(elapsed time this frame, so we have a number of units per second
	position += global_basis * Vector3.FORWARD * speed * delta
	target_position = Vector3.FORWARD * speed * delta 
	force_raycast_update()
	var collider = get_collider()
	#if we collide
	if is_colliding():
		#snap to that exact position
		global_position = get_collision_point()
		set_physics_process(false)
