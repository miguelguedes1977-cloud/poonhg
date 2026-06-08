extends CharacterBody2D
var velocidade = Vector2(200,500)
@onready var grito = $grito
func _physics_process(delta: float) -> void:
	var colisao = move_and_collide(velocidade*delta)
	if colisao != null:
		velocidade = velocidade.bounce(colisao.get_normal())
		if colisao.get_collider() .name == "Raquete":
			velocidade = velocidade * 1.02
