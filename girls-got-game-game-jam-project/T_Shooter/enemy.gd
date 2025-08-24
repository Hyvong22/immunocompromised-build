extends CharacterBody2D


@onready var player = $/root/t_shooter/Player
@onready var base_game = $/root/t_shooter
const SPEED = 90
var hp = 3
var stun = false

func _physics_process(delta: float) -> void:
	if player != null and stun == false:
		velocity = (player.global_position - global_position).normalized() * SPEED
		look_at(player.global_position)
	elif stun:
		velocity = lerp(velocity, Vector2(0, 0), 0.2)
	
	move_and_slide()
	
	if hp <= 0:
		base_game.score += 10
		base_game.enemies_killed += 1
		queue_free()


func _on_hitbox_area_entered(area: Area2D) -> void:
	if area.is_in_group("Enemy_Damage"):
		base_game.score += 5
		modulate = Color(255, 255, 255)
		velocity = -velocity * 5
		hp -= 1
		stun = true
		$StunTimer.start()
		
		area.get_parent().queue_free()

func _on_stun_timer_timeout() -> void:
	modulate = Color(1, 1, 1)
	stun = false
