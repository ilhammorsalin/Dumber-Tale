extends Area2D

var isDead = false
var count = 0
var speed = 30
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@onready var player: CharacterBody2D = get_tree().get_first_node_in_group("player")
@onready var ray_cast_2d: RayCast2D = $RayCast2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if isDead == false:
		animated_sprite_2d.play("idle")
		
	if player:
		var direction = (player.global_position - global_position).normalized()
		global_position += direction * speed * delta
		# Flip sprite based on movement direction
		animated_sprite_2d.flip_h = direction.x < 0
		#animated_sprite_2d.play("walk")  # Change to "walk" animation
		
	if ray_cast_2d.is_colliding():
		global_position.y = ray_cast_2d.get_collision_point().y - 10  # Adjust offset if needed

func _on_area_entered(area: Area2D) -> void: #if slime body collidae with attack collision, slime die
	if area.is_in_group("attackGroup"):
		print_debug(count)
		isDead = true
		animated_sprite_2d.play("damaged")
		count = count + 1
		
func _on_animated_sprite_2d_animation_finished() -> void:
	if(count == 3):
		queue_free()
		return
	animated_sprite_2d.play("idle")
