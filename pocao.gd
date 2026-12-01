extends Area2D

@export var amplitude: float = 8.0  
@export var velocidade: float = 5.0 

var posicao_inicial_y: float
var tempo: float = 0.0

@onready var label_texto: Label = $LabelTexto 

func _ready() -> void:
	posicao_inicial_y = position.y
	

	if label_texto:
		label_texto.visible = false
	
	if not body_entered.is_connected(_on_body_entered):
		body_entered.connect(_on_body_entered)

func _process(delta: float) -> void:
	tempo += delta * velocidade
	position.y = posicao_inicial_y + sin(tempo) * amplitude

func _on_body_entered(body: Node2D) -> void:
	if body.has_method("coletar_item_especial"):
		body.coletar_item_especial()
		
		
		if label_texto:
			var global_pos = label_texto.global_position
			label_texto.get_parent().remove_child(label_texto)
			get_tree().current_scene.add_child(label_texto)
			label_texto.global_position = global_pos
			
			
			label_texto.visible = true
			
			
			await get_tree().create_timer(1.0).timeout
			label_texto.queue_free()
		
		
		queue_free()
