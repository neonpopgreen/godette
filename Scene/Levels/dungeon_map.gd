extends Node3D

	
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_door_area_body_entered(body: Node3D) -> void:
	#const overworld = preload("res://Scene/Levels/overworld_map.tscn")
	#var overworld = Test.overworld
	#var o = overworld.instantiate()
	var o = Test.overworldInit
	
	#get_tree().get_root().get_node("Level/Environment/Dungeon_map").hide()
	get_tree().get_root().get_node("Level/Environment/Dungeon_map").queue_free()
	#remove_child(get_tree().get_root().get_node("Level/Environment/Dungeon_map"))
	get_tree().get_root().get_node("Level/Environment").add_child(o)
	get_tree().get_root().get_node("Level/Entities/Player").set_position(Vector3(-4,-30,354))
	
