extends Node3D

var base_y: float
var time_passed: float = 0.0

func _ready():
	base_y = position.y

func _process(delta: float) -> void:
	time_passed += delta
	rotate_y(delta * 2)
	position.y = base_y + cos(time_passed * 1.8) * 0.25
