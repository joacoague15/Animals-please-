extends Node2D

var cliente_actual: Dictionary = {}
var esperando_eleccion: bool = false

@onready var cartas: Array = [$Carta1, $Carta2, $Carta3]

func _ready() -> void:
	randomize()
	$FeedbackLabel.text = ""
	
	# Conectar las señales de las cartas una sola vez
	for carta in cartas:
		carta.carta_elegida.connect(_on_carta_elegida)
	
	siguiente_cliente()

func siguiente_cliente() -> void:
	$FeedbackLabel.text = ""
	
	# Elegir cliente
	cliente_actual = Data.cliente_random()
	$PedidoLabel.text = '"' + cliente_actual.pedido + '"'
	
	# Asignar datos a las 3 cartas (no las creamos, ya existen)
	var cartas_data = Data.cartas_para_cliente(cliente_actual.carta_correcta)
	for i in range(3):
		cartas[i].setup(cartas_data[i])
		cartas[i].disabled = false
	
	esperando_eleccion = true

func _on_carta_elegida(carta_id: String) -> void:
	print("GameScene recibió: ", carta_id)
	print("Correcta era: ", cliente_actual.carta_correcta)
	
	if not esperando_eleccion:
		return
	esperando_eleccion = false
	
	for carta in cartas:
		carta.disabled = true
	
	if carta_id == cliente_actual.carta_correcta:
		$FeedbackLabel.text = Data.FEEDBACK_ACIERTO
	else:
		$FeedbackLabel.text = Data.FEEDBACK_ERROR
	
	print("Texto seteado en FeedbackLabel: ", $FeedbackLabel.text)
	
	await get_tree().create_timer(2.5).timeout
	siguiente_cliente()
