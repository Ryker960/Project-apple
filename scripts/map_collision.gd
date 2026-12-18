extends Node3D

# Builds static trimesh collision from the imported GLB meshes.
# This keeps the map visible and gives the player solid floors and walls.
func _ready() -> void:
	call_deferred("_build_map_collision")

func _build_map_collision() -> void:
	var static_body := StaticBody3D.new()
	static_body.name = "GeneratedMapCollision"
	add_child(static_body)

	var meshes := find_children("*", "MeshInstance3D", true, false)
	var added := 0
	for item in meshes:
		var mesh_instance := item as MeshInstance3D
		if mesh_instance.mesh == null:
			continue
		var shape := mesh_instance.mesh.create_trimesh_shape()
		if shape == null:
			continue
		var collision := CollisionShape3D.new()
		collision.shape = shape
		collision.transform = static_body.global_transform.affine_inverse() * mesh_instance.global_transform
		static_body.add_child(collision)
		added += 1

	print("Map collision ready. Meshes with collision: ", added)
