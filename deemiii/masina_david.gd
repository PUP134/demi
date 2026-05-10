extends Area2D

var player_near = false

@onready var mesaj_panel = $MesajPanel
@onready var mesaj_text = $MesajPanel/MesajText

func _ready():
	mesaj_panel.visible = false
	mesaj_text.text = "Uite masina lui David...\nCe face aici?? блядь..."

func _process(_delta):
	if player_near and Input.is_action_just_pressed("interact"):
		mesaj_panel.visible = true

func _on_body_entered(body):
	if body.name == "Demi":
		player_near = true

func _on_body_exited(body):
	if body.name == "Demi":
		player_near = false
		mesaj_panel.visible = false
