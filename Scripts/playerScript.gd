extends CharacterBody2D

var SPEED = 75.0
const JUMP_VELOCITY = -300.0
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@onready var collision_shape_2d: CollisionShape2D = $Area2D/CollisionShape2D



var hasDJ = false;
var isAttacking = false

func _physics_process(delta: float) -> void:
	
	if isAttacking:
		velocity.x = 0
		move_and_slide()
		return
	
	if is_on_floor():
		hasDJ = false
	
	if not is_on_floor():
		velocity += get_gravity() * delta

	if Input.is_action_just_pressed("Jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	elif Input.is_action_just_pressed("Jump") and not is_on_floor() and hasDJ == false:
		velocity.y = JUMP_VELOCITY
		hasDJ = true

	var direction := Input.get_axis("move_left", "move_right")
	
	if direction > 0:
		animated_sprite_2d.flip_h = true
		collision_shape_2d.position.x = 7.25
	elif direction < 0:
		animated_sprite_2d.flip_h = false
		collision_shape_2d.position.x = -7.25
		
	if Input.is_action_just_pressed("attack") and is_on_floor():
		animated_sprite_2d.play("attack")
		isAttacking = true
		$Area2D/CollisionShape2D.disabled = false #enable attack collision
		return

	if not isAttacking:
		if is_on_floor():
			if direction == 0:
				animated_sprite_2d.play("idle")
			else:
				if Input.is_action_pressed("run"):
					SPEED = 150
					animated_sprite_2d.play("run")
				else:
					SPEED = 75.0
					animated_sprite_2d.play("walk")
		elif not is_on_floor():
			animated_sprite_2d.play("jump")
		else:
			animated_sprite_2d.play("doubleJump")  

	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	move_and_slide()

func _on_animated_sprite_2d_animation_finished():
	if animated_sprite_2d.animation == "attack":
		isAttacking = false
		$Area2D/CollisionShape2D.disabled = true #disable attack collision
