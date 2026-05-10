extends CharacterBody2D

@export var speed = 200.0
@onready var anim = $AnimatedSprite2D

func _physics_process(_delta):
	var direction = Vector2.ZERO

	if Input.is_action_pressed("ui_right"):
		direction.x += 1
	if Input.is_action_pressed("ui_left"):
		direction.x -= 1
	if Input.is_action_pressed("ui_down"):
		direction.y += 1
	if Input.is_action_pressed("ui_up"):
		direction.y -= 1

	velocity = direction.normalized() * speed
	move_and_slide()

	if direction == Vector2.ZERO:
		if anim.animation != "idle":
			anim.play("idle")
	elif abs(direction.x) > abs(direction.y):
		if direction.x > 0:
			if anim.animation != "walk_right":
				anim.play("walk_right")
		else:
			if anim.animation != "walk_left":
				anim.play("walk_left")
	else:
		if direction.y > 0:
			if anim.animation != "walk_down":
				anim.play("walk_down")
		else:
			if anim.animation != "walk_up":
				anim.play("walk_up")


func _on_masina_david_body_entered(body: Node2D) -> void:
	pass # Replace with function body.


func _on_masina_david_body_exited(body: Node2D) -> void:
	pass # Replace with function body.

@onready var scene_root = get_tree().current_scene
func _ready():
	var scene_root = get_tree().current_scene

	# baie -> hol
	if GameManager.last_door == "din_baie":
		if scene_root.has_node("SpawnBaie"):
			global_position = scene_root.get_node("SpawnBaie").global_position

	# hol -> baie
	elif GameManager.last_door == "din_hol":
		if scene_root.has_node("SpawnHol"):
			global_position = scene_root.get_node("SpawnHol").global_position

	# liceu -> curte
	elif GameManager.last_door == "din_liceu":
		if scene_root.has_node("SpawnCurte"):
			global_position = scene_root.get_node("SpawnCurte").global_position

	# curte -> liceu
	elif GameManager.last_door == "din_curte":
		if scene_root.has_node("SpawnLiceu"):
			global_position = scene_root.get_node("SpawnLiceu").global_position

	# scari jos -> sus
	elif GameManager.last_door == "scari_sus":
		if scene_root.has_node("SpawnScariSus"):
			global_position = scene_root.get_node("SpawnScariSus").global_position

	# scari sus -> jos
	elif GameManager.last_door == "scari_jos":
		if scene_root.has_node("SpawnScariJos"):
			global_position = scene_root.get_node("SpawnScariJos").global_position

	# holcv -> aula
	elif GameManager.last_door == "din_holcv":
		if scene_root.has_node("SpawnHolCV"):
			global_position = scene_root.get_node("SpawnHolCV").global_position

	# aula -> holcv
	elif GameManager.last_door == "din_aula":
		if scene_root.has_node("SpawnAula"):
			global_position = scene_root.get_node("SpawnAula").global_position

	# node_2d -> hol_cn
	elif GameManager.last_door == "din_node2d_scari_dreapta":
		if scene_root.has_node("SpawnHolCN"):
			global_position = scene_root.get_node("SpawnHolCN").global_position

	# hol_cn -> node_2d
	elif GameManager.last_door == "din_holcn_scari_jos":
		if scene_root.has_node("SpawnScariDreaptaJos"):
			global_position = scene_root.get_node("SpawnScariDreaptaJos").global_position

	GameManager.last_door = ""
