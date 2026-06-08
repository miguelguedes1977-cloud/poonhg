extends CharacterBody2D
var velocidade = Vector2 (0,0)
func _physics_process(delta: float) -> void:
	velocidade = Vector2 (0,0)
	if Input.is_action_pressed("ui_left"):
		velocidade.x = -400
	if Input.is_action_pressed ("ui_right"):
		velocidade.x = 400
	move_and_collide(velocidade * delta)
