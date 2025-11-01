extends CharacterBody2D

@export var speed = 40

func _ready() -> void:
	velocity = transform.x * speed
	

func _physics_process(delta):
	move_and_slide()
