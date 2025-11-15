extends Node2D

func _ready():
	$Goal.reached_goal.connect(_on_goal_reached)

func _on_goal_reached():
	print("¡Ganaste!")
	get_tree().reload_current_scene() # reinicia el nivel
	
