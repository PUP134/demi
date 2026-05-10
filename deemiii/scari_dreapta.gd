extends Area2D

func _on_body_entered(body):
	if body.name == "Demi":
		GameManager.last_door = "din_node2d_scari_dreapta"
		get_tree().change_scene_to_file("res://hol_cn.tscn")
