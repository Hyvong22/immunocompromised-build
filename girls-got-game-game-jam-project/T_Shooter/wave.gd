extends Label


@onready var base_game = $/root/t_shooter

func _process(delta: float) -> void:
	text = "Wave: " + str(base_game.wave)
	
	if base_game.wave == 4:
		text = "END"
