extends Node2D


var enemy_scene = preload("res://T_Shooter/enemy.tscn")
@onready var player = $/root/t_shooter/Player
var score = 0
var enemies_killed = 0
var enemy_kill_cap = 15
var wave = 1

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_timer_timeout() -> void:
	var enemy = enemy_scene.instantiate()
	enemy.global_position = Vector2((randi_range(-500, get_viewport_rect().size.x + 500)), (randi_range(-500, get_viewport_rect().size.y + 500)))
	while enemy.global_position.distance_squared_to(player.global_position) < 10000:
		enemy.global_position = Vector2((randi_range(-500, get_viewport_rect().size.x + 500)), (randi_range(-500, get_viewport_rect().size.y + 500)))
	
	add_child(enemy)
	
	if enemies_killed == enemy_kill_cap:
		wave += 1
		enemies_killed = 0
		enemy_kill_cap += 15
	
	if wave == 2:
		$Timer.wait_time = 1.5
	elif wave == 3:
		$Timer.wait_time = 1.0
	elif wave == 4:
		$Timer.stop()
		$SceneTimer.start()

func _on_scene_timer_timeout() -> void:
	get_tree().change_scene_to_file("res://outro_scene.tscn")
