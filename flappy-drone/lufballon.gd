extends Node2D
@export var lufiID = 0
var originalY = 0
@onready var collision_shape_2d: CollisionShape2D = $Area2D/CollisionShape2D
@onready var lufi: Sprite2D = $Lufi



func _ready() -> void:
	originalY = global_position.y
	print(lufiID)

func _process(delta: float) -> void:
	if lufiID == GameData.correct[GameData.index]:
		collision_shape_2d.global_position.y = 500
		lufi.visible = false
	else:
		collision_shape_2d.global_position.y = originalY
		lufi.visible = true
