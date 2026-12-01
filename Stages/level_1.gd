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
		var currentDist = 0
		
		if dir == "left":
			ball.position.x -= speed * delta
			currentDist = place.x - ball.position.x
		elif dir == "right":
			ball.position.x += speed * delta
			currentDist =  ball.position.x - place.x
		elif dir == "up":
			ball.position.y -= speed * delta
			currentDist = place.y - ball.position.y
		else:
			ball.position.y += speed * delta
			currentDist =  ball.position.y - place.y
		
		var percent = clamp(currentDist/220, 0, 1)
		var ballSize = lerp(0.1, 1.0, percent)
		
		ball.scale.x = ballSize
		ball.scale.y = ballSize
		


func _spawnBalls() -> void:
	var randBall = balls.pick_random()
	var newBall = randBall.instantiate()
	currentBalls.append(newBall)
	var direction = directions.pick_random()
	currentDirs.append(direction)
	newBall.position = place
	if direction == "up" or direction == "down":
		newBall.rotation = 1.5708
	
	newBall.scale.x = 0.001
	newBall.scale.y = 0.001
	
	add_child(newBall)
