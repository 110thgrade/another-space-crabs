extends CharacterBody2D

const  bullet_scene = preload("res://scenes/Bullet.tscn")
@onready var sprite = $Sprite2D

# @onready var shooty_part = $ShootyPart

const SPEED = 100.0
const JUMP_VELOCITY = -400.0


func _physics_process(delta: float) -> void:
	look_at(get_global_mouse_position())
	
	
	
	#look_at(get_global_mouse_position())
	velocity.x = Input.get_axis("ui_left", "ui_right") * SPEED
	velocity.y = Input.get_axis("ui_up", "ui_down") * SPEED
	
	
	
	velocity = lerp(get_real_velocity(), velocity, 0.1)
	
	if Input.is_action_just_pressed("shoot"):
		var bullet = bullet_scene.instantiate()
		bullet.global_position = $Marker2D.global_position
		bullet.rotation = rotation
		bullet.direction = (get_global_mouse_position() - global_position).normalized()
		$/root/Game.add_child(bullet)
	# $Sprite2D/Marker2D
	move_and_slide()
