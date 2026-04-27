extends Node

var score = 0
@onready var scoreText: Label = $Score

func add_point():
	score += 1
	print(score)
	scoreText.text = "You collected "+str(score)+" coins"
	
