extends CharacterBody2D

@onready var animated_sprite = $AnimatedSprite2D
const SPEED = 200
const JUMP_VELOCITY = -400.0
var attack = false
# Get the gravity from the project settings to be synced with RigidBody nodes.
var gravity = ProjectSettings.get_setting("physics/2d/default_gravity")

func _physics_process(delta):
	# Add the gravity.
	if not is_on_floor():
		velocity.y += gravity * delta
	if Input.is_action_just_pressed("Escape"):
		get_tree().change_scene_to_file("res://Scenes/main_menu.tscn")
	# Handle jump.
	if Input.is_action_just_pressed("Jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY
		animated_sprite.play("Jump")

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction = Input.get_axis("Move_Left","Move_Right")
	#if Input.is_action_just_pressed("Attack1"):
		#attack = true
		#animated_sprite.play("Attack 1")
		#await animated_sprite.animation_finished
		#attack = false
	if is_on_floor():
		if direction == 0:
			animated_sprite.play("Idle")
		if direction != 0:
			animated_sprite.play("Walk")
	else:
		animated_sprite.play("Jump")
	
		
	if direction:
		velocity.x += direction * SPEED * 2 * delta
		if abs(velocity.x) >= 250:
			velocity.x = 250 * direction
		if direction < 0:
			animated_sprite.flip_h = true
		if direction > 0:
			animated_sprite.flip_h = false
			
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		

	move_and_slide()
