extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Dialogic.timeline_ended.connect(_intro_ended)
	Dialogic.start("intro_scene_timeline")

func _intro_ended():
	Dialogic.timeline_ended.disconnect(_intro_ended)
	get_tree().change_scene_to_file("res://T_Shooter/t_shooter.tscn")
