extends Node2D

var balls: Array[PackedScene] = [preload("res://Red_Ball.tscn"), preload("res://Blue_Ball.tscn")]
var directions = ["right", "left", "up", "down"]
var currentBalls = []
var currentDirs = []

var red_Ball = balls[0]
var blue_Ball = balls[1]

var place = Vector2(576,324)
var speed = 500

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _ready() -> void:
	while true:
		_spawnBalls()
		await get_tree().create_timer(2.0).timeout

func _process(delta: float) -> void:
	_moveBall(delta)

# adds velocity and direction randomization
func _moveBall(delta: float) -> void:
	for i in range(currentBalls.size()):
		var ball = currentBalls[i]
		var dir = currentDirs[i]
		
		if dir == "left":
			ball.position.x -= speed * delta
		elif dir == "right":
			ball.position.x += speed * delta
		elif dir == "up":
			ball.position.y -= speed * delta
		else:
			ball.position.y += speed * delta


func _spawnBalls() -> void:
	var randBall = balls.pick_random()
	var newBall = randBall.instantiate()
	currentBalls.append(newBall)
	var direction = directions.pick_random()
	currentDirs.append(direction)
	newBall.position = place
	add_child(newBall)
