extends Area2D

var player_near = false

@onready var mesaj_panel = $mesaj_panel2
@onready var mesaj_text = $mesaj_panel2/mesaj_text2

func _ready():
	mesaj_panel.visible = false
	mesaj_text.text = "Icoana lui Jean Michell..."

func _process(_delta):
	if player_near and Input.is_action_just_pressed("interact"):
		mesaj_panel.visible = true

func _on_body_entered(body: Node2D) -> void:
	if body.name == "Demi":
		player_near = true

func _on_body_exited(body: Node2D) -> void:
	if body.name == "Demi":
		player_near = false
		mesaj_panel.visible = false
