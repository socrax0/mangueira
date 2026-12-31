extends CharacterBody2D

@export_node_path() var mangueira_path
@onready var mangueira:StaticBody2D = get_node(mangueira_path)

func _physics_process(delta: float) -> void:
	var mangueira_pos = mangueira.get_position()
	var distance = (mangueira_pos - position)
	
	position = position + distance.normalized()
		
pass
