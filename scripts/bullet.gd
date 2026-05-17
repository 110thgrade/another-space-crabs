extends Area2D

var direction: Vector2
const SPEED = 2

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
# Wait for 1 second, then free the bullet
	await get_tree().create_timer(1.5).timeout
	queue_free()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	global_position += direction * SPEED
	
	
	
func _on_area_entered(body):
	# Check if the body hit is in the "targets" group
	
	print("dang")
	queue_free() # Removes the target
	


func _on_body_entered(body: Node2D) -> void:
	queue_free()
