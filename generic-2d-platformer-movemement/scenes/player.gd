extends CharacterBody2D

@onready var anim = $AnimatedSprite2D

@export var speed: float = 150.0

func _physics_process(delta: float) -> void:
	var input_vector = Vector2.ZERO
	input_vector.x = Input.get_action_strength("ui_right") - Input.get_action_strength("ui_left")
	input_vector.y = Input.get_action_strength("ui_down") - Input.get_action_strength("ui_up")
	input_vector = input_vector.normalized()

	velocity = input_vector * speed
	move_and_slide()

	# Flip sprite horizontally if moving left/right
	if input_vector.x != 0:
		anim.flip_h = input_vector.x < 0

	# Play animation based on movement
	if input_vector == Vector2.ZERO:
		if anim.animation != "idle":
			anim.play("idle")
	else:
		if anim.animation != "walk":
			anim.play("walk")
