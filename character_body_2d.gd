extends CharacterBody2D

@export var speed = 800

func _ready() -> void:
	print("I'm ready now")
	
func _input(event: InputEvent) -> void:
	pass
	
func _unhandled_key_input(event: InputEvent) -> void:
	pass
	
func get_input():
	var input_direction = Input.get_vector("left", "right", "up", "down")
	self.velocity = input_direction * speed

func _physics_process(delta: float) -> void:
	get_input()
	move_and_slide()
	
