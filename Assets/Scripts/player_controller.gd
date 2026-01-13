extends CharacterBody2D

class_name PlayerController


@export var speed = 10.0
@export var jump_power = 10.0

var speed_multipler = 30.0
var jump_multipler = -30.0
var direction = 0

func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity += get_gravity() * delta

	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = jump_power * jump_multipler

	direction = Input.get_axis("move_left", "move_right")
	if direction:
		velocity.x = direction * speed * speed_multipler
	else:
		velocity.x = move_toward(velocity.x, 0, speed * speed_multipler)

	move_and_slide()
