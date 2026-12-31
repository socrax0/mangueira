extends CharacterBody2D

@export_node_path() var mangueira_path
@onready var mangueira:StaticBody2D = get_node(mangueira_path)

@export var speed:float

func _physics_process(delta: float) -> void:
	_move()
pass

func _move() -> void:
	var mangueira_pos = mangueira.get_position()
	var dir = position.direction_to(mangueira_pos)
		
	position = position + dir * speed

pass
