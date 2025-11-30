extends Node

# Variables globales
var personaje_seleccionado: String = "" # "Onylou" o "Zore"
var nivel_actual: int = 1
var habilidades_desbloqueadas: Array = []

# Inventario clave
var tiene_armadura: bool = true # Empiezan con armadura

func reset_campaign():
	habilidades_desbloqueadas = []
	tiene_armadura = true
