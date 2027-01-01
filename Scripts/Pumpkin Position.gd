extends StaticBody2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	position.x = randi_range(-2304 + 7, 3456 - 7)
	position.y = randi_range(-1296 + 7, 1944 - 7)



# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass
