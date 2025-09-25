extends Node2D

@export var enemy_scene: PackedScene

var enemies_destroyed_count: int = 0
var total_enemies_to_spawn: int = 2

@onready var player_instance = $Player

func _ready():
    start_mission()
    player_instance.player_died.connect(_on_player_died)

func start_mission():
    for i in range(total_enemies_to_spawn):
        var enemy = enemy_scene.instantiate()
        add_child(enemy)
        # Position enemies off-screen to the right
        enemy.position = Vector2(randf_range(1200, 1500), randf_range(100, 500))
        enemy.destroyed.connect(_on_enemy_destroyed)

func _on_enemy_destroyed():
    enemies_destroyed_count += 1
    print("Enemy destroyed! Total: ", enemies_destroyed_count)
    if enemies_destroyed_count >= total_enemies_to_spawn:
        mission_accomplished()

func mission_accomplished():
    print("Mission Accomplished!")
    get_tree().change_scene_to_file("res://main_menu.tscn")

func _on_player_died():
    print("Player died! Reloading scene...")
    get_tree().reload_current_scene()


