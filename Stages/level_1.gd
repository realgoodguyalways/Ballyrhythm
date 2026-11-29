extends Node2D

var balls: Array[PackedScene] = [preload("res://Red_Ball.tscn"), preload("res://Blue_Ball.tscn")]
var directions = ["right", "left", "up", "down"]

var red_Ball = balls[0].instantiate()
var blue_Ball = balls[1].instantiate()

var place = Vector2(576,324)
var x = 0
var y = 0

var newY = 0
var newX = 0
var oldY = 324
var oldX = 576

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	red_Ball.position = place
	add_child(red_Ball)
	
	var move_timer := Timer.new()
	move_timer.autostart = true
	move_timer.wait_time = 1.0
	move_timer.timeout.connect(_moveBall)
	add_child(move_timer)

# adds velocity and direction randomization
func _moveBall() -> void:
	var direction = directions[1]
	x = 0
	y = 0
	if direction == "right":
		x = 1
	else: if direction == "left":
		x = -1
	else: if direction == "up":
		y = 1
	else:
		y = -1
	
	await get_tree().create_timer(0.05).timeout
	newX = oldX + x
	newY = oldY + y
	place = Vector2(newX,newY)
	oldX = newX
	oldY = newY
