extends PanelContainer
@export var button_group: ButtonGroup




# Called when the node enters the scene tree for the first time.



# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_crowbar_pressed() -> void:
	if not GameManager.cursor_state == GameManager.CurState.crowbar:
		GameManager.cursor_state = GameManager.CurState.crowbar
		print(GameManager.cursor_state)
	else:
		GameManager.cursor_state = GameManager.CurState.pointer
		$VBoxContainer/HBoxContainer/Crowbar.button_pressed = false

func _on_yoyo_pressed() -> void:
	if not GameManager.cursor_state == GameManager.CurState.yoyo:
		GameManager.cursor_state = GameManager.CurState.yoyo
		print(GameManager.cursor_state)
	else:
		GameManager.cursor_state = GameManager.CurState.pointer

func _on_boltcutters_pressed() -> void:
	if not GameManager.cursor_state == GameManager.CurState.boltcutters:
		GameManager.cursor_state = GameManager.CurState.boltcutters
		print(GameManager.cursor_state)
	else:
		GameManager.cursor_state = GameManager.CurState.pointer
