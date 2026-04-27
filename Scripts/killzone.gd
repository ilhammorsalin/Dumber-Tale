extends Area2D
@onready var myTimer: Timer = $Timer


func _on_timer_timeout():
	Engine.time_scale = 1
	get_tree().reload_current_scene()


func _on_body_entered(body: Node2D) -> void:
	print("You died")
	Engine.time_scale = 0.5
	body.get_node("CollisionShape2D").queue_free()
	myTimer.start()
