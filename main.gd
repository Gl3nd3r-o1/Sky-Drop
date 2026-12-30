extends Node2D

var points = 0

func score_points(value):
	points += value
	$Placar.text = str(points)
	
	if points < 0:
		get_tree().call_deferred("reload_current_scene")
