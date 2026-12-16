extends Area3D

## ID of Dialogue array , will start from this 
@export var dialogue_id: int

var player_in = false
var player

func _physics_process(float) -> void:
	if player_in:
		if GlobVar.WSAD:
			start_at("use_WSAD")
		if GlobVar.ARROW:
			start_at("use_Arrow")
		

func start_at(input:String):
	if Input.is_action_just_pressed(input) and player_in and player.interact:
			$DialogUI.start_at_dial(dialogue_id)
			pass

func _on_body_entered(body: Node3D) -> void:
	if body.name == "MainCharacter":
		player_in = true
		player = body
	pass # Replace with function body.

func _on_body_exited(body: Node3D) -> void:
	if body.name == "MainCharacter":
		player_in = false
	pass # Replace with function body.
