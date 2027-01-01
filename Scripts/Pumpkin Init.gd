extends Node2D

const PumpkinObject = preload("res://Scenes/Pumpkin.tscn")
var NumOfPumpkins = 40

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	for i in range(NumOfPumpkins):
		var Pumpkin = PumpkinObject.instantiate()
		add_child(Pumpkin)
