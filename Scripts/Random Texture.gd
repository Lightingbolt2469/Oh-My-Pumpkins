extends Sprite2D

var RandomTexture = [preload("res://Sprites/Pumpkin1.png"), preload("res://Sprites/Pumpkin2.png"), preload("res://Sprites/Pumpkin3.png")]
var RandomTextureID = randi_range(0,2)
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	texture = RandomTexture[RandomTextureID]
