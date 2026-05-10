extends Area2D

func _on_body_entered(body):
	if body.name == "Demi":
		GameManager.last_door = "din_holcn_scari_jos"
		get_tree().change_scene_to_file("res://node_2d.tscn")
