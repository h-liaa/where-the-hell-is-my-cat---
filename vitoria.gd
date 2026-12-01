extends Control

func _input(event: InputEvent) -> void:
	if Input.is_action_just_pressed("ui_select"):
		get_tree().change_scene_to_file("res://recursos/menu.tscn")
