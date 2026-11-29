extends Button

@onready var plr = $"../Player"

var speed = 350

func right(dl):
	plr.position.x -= speed * dl

func _process(delta):
	if button_pressed:
		right(delta)
	
