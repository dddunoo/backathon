extends CharacterBody2D

@export var speed = 400
@export var stopping_distance = 100 

func _ready() -> void:
	Input.set_mouse_mode(Input.MOUSE_MODE_HIDDEN)


func _physics_process(delta):
	if Input.is_action_just_pressed("quit"):
		get_tree().quit()
	var mouse_position = get_global_mouse_position()
	var mouse_position_relative = mouse_position + Vector2(-950, -600)
	var distance = position.distance_to(mouse_position_relative)
	
	if (distance > stopping_distance):
		look_at(mouse_position)
		velocity = transform.x * speed
		move_and_slide()
	else:
		velocity = Vector2.ZERO
		
	
