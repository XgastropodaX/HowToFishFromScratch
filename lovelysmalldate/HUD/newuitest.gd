extends Control


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_test_pressed() -> void:
	$MenuInputManager.open_menu($"../Submenu", $VBoxContainer/HBoxContainer/Test )


func _on_nope_pressed() -> void:
	$MenuInputManager.open_menu($"../Submenu", $VBoxContainer/HBoxContainer/Nope )


func _on_youdidit_pressed() -> void:
	$MenuInputManager.close_menu()
