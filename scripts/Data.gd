extends Node

# === CARTAS ===
const CARTAS = [
	{
		"id": "estrella",
		"nombre": "La Estrella",
		"descripcion": "Alivia adicciones y manías"
	},
	{
		"id": "sol",
		"nombre": "El Sol",
		"descripcion": "Trae suerte y prosperidad"
	},
	{
		"id": "torre",
		"nombre": "La Torre",
		"descripcion": "Caos y destrucción"
	},
	{
		"id": "luna",
		"nombre": "La Luna",
		"descripcion": "Revela secretos ocultos"
	},
	{
		"id": "ermitano",
		"nombre": "El Ermitaño",
		"descripcion": "Sanación y soledad reparadora"
	},
	{
		"id": "amantes",
		"nombre": "Los Amantes",
		"descripcion": "Vínculos y decisiones del corazón"
	}
]

# === CLIENTES ===
const CLIENTES = [
	{"pedido": "Quiero dejar de fumar...", "carta_correcta": "estrella"},
	{"pedido": "Necesito ganar la lotería.", "carta_correcta": "sol"},
	{"pedido": "Mi vecino arruinó mi jardín. Quiero venganza.", "carta_correcta": "torre"},
	{"pedido": "Sospecho que mi socio me está mintiendo.", "carta_correcta": "luna"},
	{"pedido": "Estoy agotado. No doy más.", "carta_correcta": "ermitano"},
	{"pedido": "No sé si seguir con mi pareja.", "carta_correcta": "amantes"},
	{"pedido": "Tengo una entrevista de trabajo importante mañana.", "carta_correcta": "sol"},
	{"pedido": "No puedo parar de morderme las uñas.", "carta_correcta": "estrella"},
	{"pedido": "Mi jefe me hace la vida imposible.", "carta_correcta": "torre"},
	{"pedido": "Siento que alguien me oculta algo grave.", "carta_correcta": "luna"}
]

# === MENSAJES DE FEEDBACK ===
const FEEDBACK_ACIERTO = "Las cartas han hablado con verdad."
const FEEDBACK_ERROR = "Las cartas guardan silencio."

# Devuelve un cliente aleatorio
static func cliente_random() -> Dictionary:
	return CLIENTES[randi() % CLIENTES.size()]

# Devuelve 3 cartas aleatorias, garantizando que la correcta esté incluida
static func cartas_para_cliente(carta_correcta_id: String) -> Array:
	var correcta = null
	var resto = []
	for c in CARTAS:
		if c.id == carta_correcta_id:
			correcta = c
		else:
			resto.append(c)
	resto.shuffle()
	var seleccion = [correcta, resto[0], resto[1]]
	seleccion.shuffle()
	return seleccion
