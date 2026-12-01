extends CharacterBody2D

@export var velocidade: float = 100.0
@export var projecil_scene: PackedScene # Arraste a cena do projétil aqui no inspetor

@onready var sprite = $AnimatedSprite2D
@onready var timer_disparo = $TimerDisparo
@onready var posicao_tiro = $PosicaoTiro

var jogador = null

func _ready():
	
	jogador = get_tree().get_first_node_in_group("jogador")
	timer_disparo.timeout.connect(_on_disparar)

func _physics_process(delta):
	
	velocity.x = -velocidade
	
	
	$monstrinho.flip_h = true
	
	move_and_slide()

func _on_disparar():
	if projecil_scene:
		
		var projecil = projecil_scene.instantiate()
		projecil.global_position = posicao_tiro.global_position
		
		get_tree().current_scene.add_child(projecil)
		



func _on_area_dano_body_entered(body: Node2D) -> void:
	if body.is_in_group("jogador"):
		print("Jogador detectado")
		print("Estado da poção: ", body.tem_item_especial)
		if body.tem_item_especial == true:
			print("Monstro detectado e derrotado")
			queue_free()
		else:
			print("O jogador voltou à cena anterior")
			get_tree().change_scene_to_file("res://terceira.tscn")
