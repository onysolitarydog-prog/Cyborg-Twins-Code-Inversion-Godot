extends Control

func _ready():
	# Aseguramos que el foco empiece en el primer botón (para usar Gamepad/Teclado)
	$VBoxContainer/BotonHistoria.grab_focus()

func _on_boton_historia_pressed():
	# Vamos a la selección de personaje/guardado
	get_tree().change_scene_to_file("res://menus/SaveSelect.tscn")

func _on_boton_arcade_pressed():
	get_tree().change_scene_to_file("res://menus/ArcadeMenu.tscn")
