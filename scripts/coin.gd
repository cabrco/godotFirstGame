extends Area2D

@onready var player: CharacterBody2D = $"../../Player"
@onready var game_manager: Node = %GameManager
@onready var animation_player: AnimationPlayer = $AnimationPlayer


func _on_body_entered(body: Node2D) -> void:
	if body == player:
		game_manager.add_point()
		animation_player.play("pickup")
