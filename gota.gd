extends Area2D

const VELOCITY = 250.0
@export var value = 1

func back_to_top():
	position.y = -40
	position.x = randf_range(1, 1151)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	position.y += VELOCITY * delta
	
	if position.y >= 648:
		back_to_top()
		get_parent().score_points(-20)

func _on_body_entered(body: Node2D) -> void: 
	if body.name == "Player":
		get_parent().score_points(value)
		back_to_top()
