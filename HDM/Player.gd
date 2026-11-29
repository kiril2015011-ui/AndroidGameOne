extends Sprite2D

var speed = 350

func _process(delta):
	if Input.is_action_pressed("A"):
		position.x -= speed * delta;
	elif Input.is_action_pressed("D"):
		position.x += speed * delta;
	
	if position.x <= 75:
		position.x = 75
		return
	elif position.x >= 872:
		position.x = 872
		return
