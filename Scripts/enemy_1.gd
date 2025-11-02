extends Node2D

const speed = 150
var direction = 1

@onready var ray_right = $"RayCast right"
@onready var ray_left = $'RayCast left'
@onready var animate = $AnimatedSprite2D

func _process(delta):
	if ray_right.is_colliding():
		direction = -1
		animate.flip_h = true
	if ray_left.is_colliding():
		direction = 1
		animate.flip_h = false
	position.x += speed * direction * delta
