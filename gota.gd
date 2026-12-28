extends Area2D

const VELOCITY = 200.0

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	position.y += VELOCITY * delta
	
	if position.y >= 648:
		position.y = -40
		position.x = randf_range(1, 1151)
