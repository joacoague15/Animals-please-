extends Node2D

func _ready() -> void:
	$Button.pressed.connect(_on_empezar_pressed)

func _on_empezar_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/GameScene.tscn")
