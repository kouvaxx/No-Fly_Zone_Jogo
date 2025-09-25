extends Control

func _on_StartButton_pressed():
    get_tree().change_scene_to_file("res://game.tscn")

func _on_SettingsButton_pressed():
    print("Settings button pressed!")

func _on_ExitButton_pressed():
    get_tree().quit()


