extends CharacterBody2D

var driv = false
var gold = 200
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity.y += delta * 100
	if driv:
		velocity.x = 60
	move_and_slide()


func _on_button_pressed() -> void:
	driv = true


func _on_finish_body_entered(body: Node2D) -> void:
	if body.name == "truck":
		get_tree().change_scene_to_file("res://win.tscn")
