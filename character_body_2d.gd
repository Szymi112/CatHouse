extends CharacterBody2D


const SPEED = 450.0
const JUMP_VELOCITY = -400.0
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D


func _physics_process(delta: float) -> void:
	#Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var directionx := Input.get_axis("ui_left", "ui_right")
	#var directiony := Input.get_axis("ui_up", "ui_down")
	if directionx:
		if velocity.x<0:
			animated_sprite_2d.flip_h=true
		elif velocity.x>0:
			animated_sprite_2d.flip_h=false
		animated_sprite_2d.animation="Run"
		velocity = Vector2(directionx,velocity.y) * SPEED
	else:
		animated_sprite_2d.animation="Idle"
		velocity.x = move_toward(velocity.x,0,SPEED/6)
	
	move_and_slide()
