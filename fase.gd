extends Node3D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func atirar_raio_da_camera_fps(mouse_pos: Vector2):
	
	var camera = get_viewport().get_camera_3d()
	var origin = camera.project_ray_origin(mouse_pos)
	var end = origin + camera.project_ray_normal(mouse_pos) * 1000
	var space_state = get_world_3d().direct_space_state
	
	var query = PhysicsRayQueryParameters3D.create(origin, end)
	query.exclude = [$personagem] # Excluímos o personagem do RayCast
	var result = space_state.intersect_ray(query)
	
	if result.is_empty(): # Retornamos não só a posição, mas o
		return null      # o resultado inteiro do RayCast
	else:
		return result
		
		
