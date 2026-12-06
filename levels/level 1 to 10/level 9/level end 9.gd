extends Area2D


func _on_body_entered(body: Node2D) -> void:
	get_tree().change_scene_to_file("res://levels/level 1 to 10/level 10/level 10.tscn")
