class_name Level
extends Node3D

var fireball_scene : PackedScene = preload("res://Scene/vfx/fireball.tscn")
const scenes = {
	'dungeon' : "res://Scene/Levels/dungeon.tscn",
	'overworld' : "res://Scene/Levels/overworld.tscn"
}
func _ready() -> void:
	
	
	
	for entity in $Entities.get_children():
		if entity.has_signal("cast_spell"):
			entity.connect("cast_spell",create_fireball)
		
func create_fireball(type: String, pos: Vector3, direction: Vector2, size: float):
	var fireball = fireball_scene.instantiate()
	$Projectiles.add_child(fireball)
	fireball.global_position = pos
	fireball.direction = direction
	fireball.setup(size)
	
func switch_level(target: String):
	call_deferred('_switch_level',target)

func _switch_level(target: String):
	get_tree().change_scene_to_file(scenes[target])


	
	
