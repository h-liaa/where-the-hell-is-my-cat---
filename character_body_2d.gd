extends CharacterBody2D

const SPEED = 500.0
var velocidade_pulo = -600
var tem_item_especial: bool = false 

func _physics_process(delta: float) -> void:
	velocity.x = 0
	velocity.y = 0 

	if Input.is_action_pressed('ui_left') or Input.is_key_pressed(KEY_A):
		velocity.x = -1 * SPEED
	if Input.is_action_pressed('ui_right') or Input.is_key_pressed(KEY_D):
		velocity.x = 1 * SPEED
	
	
	if Input.is_action_pressed('ui_up') or Input.is_key_pressed(KEY_W):
		velocity.y = -1 * SPEED
	if Input.is_action_pressed('ui_down') or Input.is_key_pressed(KEY_S):
		velocity.y = 1 * SPEED

	if velocity != Vector2.ZERO:
		$"Animação personagem".play("Andar") 
		if velocity.x < 0:
			$"Animação personagem".flip_h = true
		elif velocity.x > 0:
			$"Animação personagem".flip_h = false
	else:
		$"Animação personagem".play("Parar") 

	move_and_slide()

func _on_tras_body_entered(body: Node2D) -> void:
	if body.name == "spike":
		get_tree().change_scene_to_file("res://novacena.tscn")



	if body.is_in_group("ItemColetavel"):
		coletar_item_especial()
		body.queue_free() 


func coletar_item_especial() -> void:
	tem_item_especial = true
	print("Poção coletada! Agora você pode derrotar o monstro!")
	
	
	var texto_ui = get_node_or_null("../CanvasLayer/TextoColeta")
	if texto_ui:
		texto_ui.visible = true


var vida: int = 3

func perder_vida(quantidade: int):
	vida -= quantidade
	print("Vida atual: ", vida)
	if vida <= 0:
		print("Game Over")
		


func _on_area_detecao_body_entered(body):
	if body.is_in_group("monstro"):
		
		body.queue_free()
		
		velocity.y = -300
		
