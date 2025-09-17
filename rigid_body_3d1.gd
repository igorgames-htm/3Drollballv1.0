extends RigidBody3D

@onready var cermar = get_tree().get_current_scene().get_node("Camera3D")
const TORQUE_FORCE = 13

func _physics_process(delta):
	if Globals.move:
		var forward = cermar.transform.basis.y.normalized()
		forward = forward.rotated(Vector3.UP, deg_to_rad(90))
	
		# Movement
		if Input.is_key_pressed(KEY_W):
			apply_torque(forward * TORQUE_FORCE)
		if Input.is_key_pressed(KEY_S):
			apply_torque(forward * -TORQUE_FORCE)
		# Reset if fallen
		if position.y <= -5:
			linear_velocity = Vector3.ZERO
			angular_velocity = Vector3.ZERO
			global_position = Vector3.ZERO
			position = Vector3(0,0,0)
