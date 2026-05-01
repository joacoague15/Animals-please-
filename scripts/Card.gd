extends Button

signal carta_elegida(carta_id: String)

var carta_data: Dictionary = {}

func _ready() -> void:
	pressed.connect(_on_pressed)

func setup(data: Dictionary) -> void:
	carta_data = data
	$Nombre.text = data.nombre
	$Descripcion.text = data.descripcion

func _on_pressed() -> void:
	print("CARTA CLICKEADA: ", carta_data.id)
	carta_elegida.emit(carta_data.id)
