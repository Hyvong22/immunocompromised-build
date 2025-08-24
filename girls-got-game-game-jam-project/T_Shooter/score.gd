extends Label


@onready var base_game = $/root/t_shooter

func _process(delta: float) -> void:
	text = "Score: " + str(base_game.score)
