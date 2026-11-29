extends ColorRect

var speed = randf_range(470, 490)

@onready var plr = $"../Player/ColorRect"

func _ready():
	position.x = randf_range(0, 892)
	
func randoms():
	position.x = randf_range(0, 892)
	
func spreed():
	speed = randf_range(300, 350)

func _process(delta):

	if get_global_rect().intersects(plr.get_global_rect()):
		print("heello")
		get_tree().change_scene_to_file("res://Gameover.tscn")
		return
	
	if position.y > 1197:
		position.y = -20
		randoms()
		spreed()
		
	position.y += speed * delta
