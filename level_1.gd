extends Node2D

var gold = 100
var l = []
var delete = false
var beam = false
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	$CanvasLayer2/Panel/Label.text = str(gold)


func _on_area_2d_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
		if delete:
			for i in l:
				var r = Rect2(i.global_position,Vector2(12,3.75))
				var h =r.has_point(get_global_mouse_position()) 
			
				if h:
					l.erase(i)
					i.queue_free()
					gold += 10
					return
			return
		if beam:
			if  gold >= 20:
				var b = preload("res://balka.tscn").instantiate()
				add_child(b)
				b.global_position= get_global_mouse_position()
				b.rotation_degrees = -23.4
				gold -= 20
			return
		if gold >= 10:
			var bridge = preload("res://bridge.tscn").instantiate()
			add_child(bridge)
			bridge.global_position = get_global_mouse_position()
			l.append(bridge)
			gold -= 10
		

func _on_button_2_pressed() -> void:
	get_tree().reload_current_scene()


func _on_button_3_pressed() -> void:
	delete = not delete


func _on_button_pressed() -> void:
	if $balka/Bend.global_position.distance_to($Marker2D.global_position) > 4:
		print("fu")
		return
		
	var e = $balka/Dend.global_position
	
	for i in l:
		var p = i.global_position
		if e.x >= p.x and e.x <= p.x + 12 and abs(e.y-(p.y+3.75)) <= 3:
			print("yes")
			return
			
	print("NOOO")
	
	for i in l:
		i.get_node("CollisionShape2D").set_deferred("disabled",true)
	
	
func _on_button_4_pressed() -> void:
	beam = not beam


func _on_button_5_pressed() -> void:
	get_tree().change_scene_to_file("res://main.tscn")
