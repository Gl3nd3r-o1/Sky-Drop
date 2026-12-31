extends Node2D

var points = 0
var lifes = 3
var abscense = 0

func tracks_abscenses():
	abscense += 1
	if abscense >= 5:
		lose_life()
		abscense = 0

func lose_life():
	lifes -= 1
	if lifes <= 0:
		get_tree().call_deferred("reload_current_scene")
	$Vidas.text = str(lifes)


func score_points(value):
	points += value
	$Placar.text = str(points)
	
	if points < 0:
		get_tree().call_deferred("reload_current_scene")
