extends Node3D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_area_3d_body_entered(body: Node3D) -> void:
	var dungeon := preload("res://Scene/Levels/dungeon_map.tscn")
	var d = dungeon.instantiate()
	
	get_tree().get_root().get_node("Level/Environment/Overworld_map").queue_free()
	get_tree().get_root().get_node("Level/Environment").add_child(d)
	get_tree().get_root().get_node("Level/Entities/Player").set_position(Vector3(9,3,2))
