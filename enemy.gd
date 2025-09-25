extends Area2D

signal destroyed

@export var speed: float = 100.0
@export var health: int = 10

func _process(delta):
    position.x -= speed * delta
    if position.x < -100: # Assuming screen edge plus some margin
        queue_free()

func take_damage(amount: int):
    health -= amount
    print("Enemy took ", amount, " damage. Health: ", health)
    if health <= 0:
        health = 0
        emit_signal("destroyed")
        queue_free()
        print("Enemy Destroyed!")


