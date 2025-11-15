extends Area2D

signal reached_goal

func _ready():
	self.body_entered.connect(_on_body_entered)

func _on_body_entered(body):
	if body.name == "Player":
		emit_signal("reached_goal")
