extends Button

@onready var plr = $"../Player"

var speed = 350

func left(dl):
	plr.position.x += speed * dl

func _process(delta):
	if button_pressed:
		left(delta)
	
