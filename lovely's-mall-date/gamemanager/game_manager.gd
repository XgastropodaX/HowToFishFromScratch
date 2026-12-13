extends Node
@onready var player: CharacterBody3D
@onready var interaction = 0.0
@onready var tween
@onready var minigaming = false
@onready var instance
@onready var scene
@onready var full_image: TextureRect
@onready var dialogue_interactor
@onready var item_name = ""

enum CurState {
	crowbar,
	yoyo,
	boltcutters,
	pointer
}

var cursor_state = CurState.pointer

func _ready():
	pass

func _unhandled_key_input(event: InputEvent) -> void:
	if event.is_action_pressed("tester"):
		pass
		#var scene = load("res://systems/minigame test.tscn")
		#var instance = scene.instantiate()
		#add_child(instance)
		
		#var destination: String
		#if get_tree().current_scene.name == "World":
			#destination = "res://levels/engine_room.tscn"
		#if get_tree().current_scene.name == "engine_room":
			#destination = "res://levels/world.tscn"
		#get_tree().change_scene_to_file(destination)

#Record the speaker's name and the text associated in a dictionary of arrays.
var history: Array = []	
#Records the name of the item from the metadata so it can be displayed in the hud
var inventory: Array = []

func _process(delta: float) -> void:
	pass

func teleport(destination,gibble,fade):
	player.moveable = false
	if fade == "y":
		player.audio_stream_player.play()
		player.animation_player.play("fade")
		await player.animation_player.animation_finished
	get_tree().change_scene_to_file(destination)
	

func dialogue(balloon,script,text,interactable):
	player.moveable = false
	var balloon_node = DialogueManager.show_dialogue_balloon_scene(balloon, script, text)
	dialogue_interactor = interactable
	balloon_node.dialogue_change_signal.connect(dialogue_change)
	balloon_node.exterior_change_signal.connect(exterior_change)
	balloon_node.kill_dave_matthews.connect(dave_matthews)
	balloon_node.change_portrait.connect(change_animation)
	balloon_node.change_balloon.connect(change_balloon)

func get_item(item: String, type: String):
	inventory.append({"item": item, "type": type})


func exterior_change(change):
	pass
	
################################################################################
#Change Sprite
################################################################################
func change_animation(change_animation):
	get_node("Menus/HUD/LovelyPortrait").animation = change_animation
	
	
################################################################################
#Full Screen
################################################################################
func change_balloon(change_balloon, dave, line):
	match change_balloon:
		"full":
			var SCRIPT = load("res://Dialogue/writing/lovelyRoom1.dialogue")
			var BALLOON = load("res://Dialogue/FullBalloon/Fullballoon.tscn")
			dialogue(BALLOON,SCRIPT, line,self)
			dave.queue_free()
		"talk":
			var SCRIPT = load("res://Dialogue/writing/lovelyRoom1.dialogue")
			var BALLOON = load("res://Dialogue/Talking Balloon/balloon.tscn")
			dialogue(BALLOON,SCRIPT, line,self)
			dave.queue_free()
		_:
			print("nope...try again!")


################################################################################
#FullCGChange
################################################################################
func change_cg(change_animation):
	get_node("Menus/HUD/LovelyPortrait").animation = change_animation
	
			
################################################################################
#Dave Matthews
################################################################################
func dave_matthews(dave_matthews):
	print(dave_matthews)
	get_node(dave_matthews).queue_free()
	
################################################################################
# Blockade Interactions!
################################################################################
func dialogue_change(next_dialogue):
	print("hello??!?")
	if not dialogue_interactor == null:
		dialogue_interactor.set_meta("Dialogue",next_dialogue)
	player.moveable = true
