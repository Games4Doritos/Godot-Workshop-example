extends Node2D

var score = 0
@onready var player = $"../../Player"
@onready var lab = $Score_lab
# Called when the node enters the scene tree for the first time.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	position.x = player.position.x + 5
	position.y = player.position.y + 2
	score += 1
	lab.text = str(score)
	

	
