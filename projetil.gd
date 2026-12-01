extends Area2D

@export var velocidade_projecil: float = 300.0

func _physics_process(delta):
	# Move o projétil para a esquerda
	global_position.x -= velocidade_projecil * delta

func _on_body_entered(body):
	
	if body.is_in_group("jogador"):
		body.perder_vida(1) # Chama a função de dano na personagem
		queue_free()        
