extends CharacterBody3D

const SPEED = 3

func _physics_process(delta: float) -> void:
	var direcao = Input.get_vector("esquerda", "direita", "cima", "baixo") * SPEED
	velocity = Vector3(direcao.x, velocity.y, direcao.y).rotated(Vector3.UP, $camera.rotation.y)
	move_and_slide()

func _unhandled_input(event):
	if event is InputEventMouseMotion:
		Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED) # Importante!
		$camera.rotation.y += -event.relative.x * 0.01
		$camera.rotation.x += -event.relative.y * 0.01
		$camera.rotation.x = clamp($camera.rotation.x, deg_to_rad(-30), deg_to_rad(60))
	
		
