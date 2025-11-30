extends CharacterBody2D

@export var nombre_personaje: String = "Onylou" # O "Zore"

# Estadísticas (Configurables en el inspector)
@export var velocidad_armadura: float = 150.0
@export var velocidad_zero: float = 300.0
@export var salto_armadura: float = -400.0
@export var salto_zero: float = -550.0

# Estado actual
var con_armadura: bool = true

func _input(event):
	# Tecla para soltar/recuperar armadura (ej: Tecla "R" o botón L1)
	if event.is_action_pressed("toggle_armor"):
		cambiar_modo()

func cambiar_modo():
	con_armadura = !con_armadura
	
	if con_armadura:
		# MODO TANQUE
		$SpriteArmadura.visible = true
		$SpriteCuerpo.visible = false
		velocity = Vector2.ZERO # Pequeña pausa dramática
		# Aquí activas colisiones grandes
		$CollisionShapeNormal.disabled = false
		$CollisionShapeZero.disabled = true
		print("¡Sistemas de defensa activos!")
		
	else:
		# MODO VELOCIDAD (ZERO)
		$SpriteArmadura.visible = false
		$SpriteCuerpo.visible = true
		# Aquí activas colisiones pequeñas (para entrar en ductos estrechos)
		$CollisionShapeNormal.disabled = true
		$CollisionShapeZero.disabled = false
		print("¡Armadura purgada! Velocidad al máximo.")

func _physics_process(delta):
	# Aplicar la velocidad según el modo actual
	var velocidad_real = velocidad_armadura if con_armadura else velocidad_zero
	# (Aquí va el código normal de movimiento usando velocidad_real)
