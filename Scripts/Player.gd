extends CharacterBody2D

var Speed = 350
var ChangeInDirection = 5
var IsWalking = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	move_and_slide()
	IsWalking = false
	if Input.is_key_pressed(KEY_A):
		rotation -= ChangeInDirection * _delta
	if Input.is_key_pressed(KEY_D):
		rotation += ChangeInDirection * _delta
	if Input.is_key_pressed(KEY_W):
		position -= transform.y * Speed * _delta
		IsWalking = true
	if Input.is_key_pressed(KEY_S):
		position += transform.y * Speed * _delta
		IsWalking = true
	if Input.is_key_pressed(KEY_LEFT):
		rotation -= ChangeInDirection * _delta
	if Input.is_key_pressed(KEY_RIGHT):
		rotation += ChangeInDirection * _delta
	if Input.is_key_pressed(KEY_UP):
		position -= transform.y * Speed * _delta
		IsWalking = true
	if Input.is_key_pressed(KEY_DOWN):
		position += transform.y * Speed * _delta
		IsWalking = true
	if IsWalking == true and not $WalkingSound.playing:
		$WalkingSound.play()
