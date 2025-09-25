extends Node2D

signal player_died

@export var turn_speed: float = 1.0
@export var max_fuel: float = 100.0
@export var fuel_consumption_rate: float = 1.0
@export var afterburner_fuel_multiplier: float = 2.0
@export var max_health: int = 100

var current_fuel: float
var current_health: int
var current_missiles: int = 5
var current_bullets: int = 100
var simulated_speed: float = 0.0
var simulated_altitude: float = 0.0

@onready var fuel_bar = $CanvasLayer/CockpitUI/FuelBar
@onready var missile_label = $CanvasLayer/CockpitUI/MissileLabel
@onready var bullet_label = $CanvasLayer/CockpitUI/BulletLabel
@onready var speedometer_needle = $CanvasLayer/CockpitUI/SpeedometerNeedle
@onready var altimeter_needle = $CanvasLayer/CockpitUI/AltimeterNeedle

func _ready():
    current_fuel = max_fuel
    current_health = max_health
    update_ui()

func _process(delta):
    handle_input(delta)
    update_fuel(delta)
    update_ui()

func handle_input(delta):
    var input_vector = Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
    # This input_vector will be used by ParallaxBackground in game.gd
    # For now, we can simulate some speed/altitude changes based on input
    simulated_speed += input_vector.y * delta * 10.0
    simulated_altitude += input_vector.x * delta * 5.0
    simulated_speed = clamp(simulated_speed, 0.0, 100.0)
    simulated_altitude = clamp(simulated_altitude, 0.0, 1000.0)

    if Input.is_action_just_pressed("fire_gun"):
        if current_bullets > 0:
            current_bullets -= 1
            print("Fire Gun! Bullets: ", current_bullets)
        else:
            print("Out of bullets!")

    if Input.is_action_just_pressed("fire_missile"):
        if current_missiles > 0:
            current_missiles -= 1
            print("Fire Missile! Missiles: ", current_missiles)
        else:
            print("Out of missiles!")

    var is_afterburner_active = Input.is_action_pressed("afterburner")
    if is_afterburner_active:
        print("Afterburner active!")

    if Input.is_action_just_pressed("change_view"):
        print("Change View!")

func update_fuel(delta):
    var fuel_drain = fuel_consumption_rate * delta
    if Input.is_action_pressed("afterburner"):
        fuel_drain *= afterburner_fuel_multiplier

    current_fuel -= fuel_drain
    current_fuel = clamp(current_fuel, 0.0, max_fuel)

    if current_fuel <= 0:
        print("Out of fuel!")
        # Consider adding a game over condition or forced landing

func update_ui():
    fuel_bar.value = (current_fuel / max_fuel) * 100
    missile_label.text = "Missiles: " + str(current_missiles)
    bullet_label.text = "Bullets: " + str(current_bullets)

    # Simulate needle rotation based on simulated speed/altitude
    # Assuming needles rotate from -90 to 90 degrees (for example)
    var speed_rotation = lerp(-PI/2, PI/2, simulated_speed / 100.0)
    speedometer_needle.rotation = speed_rotation

    var alt_rotation = lerp(-PI/2, PI/2, simulated_altitude / 1000.0)
    altimeter_needle.rotation = alt_rotation

func take_damage(amount: int):
    current_health -= amount
    print("Player took ", amount, " damage. Health: ", current_health)
    if current_health <= 0:
        current_health = 0
        emit_signal("player_died")
        print("Player Died!")


