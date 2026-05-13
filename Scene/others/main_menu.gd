extends Control

var controls := preload("res://Scene/touchkeys/control_buttons.tscn").instantiate()

var level := preload("res://Scene/Levels/level.tscn").instantiate()
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	#Possible values are: "Android", "BlackBerry 10", "Flash", "Haiku", "iOS", "HTML5", "OSX", "Server", "Windows", "WinRT", "X11"
	print(OS.get_name())
	


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_start_game_pressed() -> void:
	#get_tree().change_scene_to_file("res://Scene/Levels/level.tscn")
	#remove_child()
	$".".queue_free()
	
	get_parent().add_child(level)
	#await get_tree().create_timer(2.0).timeout
	
	#const overworld : PackedScene = preload("res://Scene/Levels/overworld_map.tscn")
	#var overworld = Test.overworld
	#var o = overworld.instantiate()
	var o = Test.overworldInit
	get_tree().get_root().get_node("Level/Environment").add_child(o)
	
	get_tree().get_root().get_node("Level/Entities/Player").set_position(Vector3(-4,-20,340))
	
	if OS.get_name() == "Android":
		get_parent().add_child(controls)
	

func _on_options_pressed() -> void:
	pass # Replace with function body.


func _on_special_pressed() -> void:
	pass # Replace with function body.
