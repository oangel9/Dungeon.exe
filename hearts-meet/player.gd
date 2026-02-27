extends CharacterBody2D

@export var speed: float = 100.
@export var jump_velocity: float = -300.0

@onready var anim: AnimatedSprite2D = $AnimatedSprite2D
var gravity: float = ProjectSettings.get_setting(
	"physics/2d/default_gravity"
) as float

func _physics_process(delta):
	# Gravity
	if not is_on_floor():
		velocity.y += gravity * delta

	# Jump
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = jump_velocity

	# Horizontal movement
	var direction := Input.get_axis("ui_left", "ui_right")
	velocity.x = direction * speed

	# Animation
	if direction < 0:
		anim.flip_h = true
		anim.play("walk")
	elif direction > 0:
		anim.flip_h = false
		anim.play("walk")
	else:
		anim.play("idle")

	move_and_slide()
