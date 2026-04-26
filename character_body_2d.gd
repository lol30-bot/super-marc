class_name Enemie
extends CharacterBody2D

@warning_ignore("unused_signal")
signal coin_collected()
  
## Maximum speed at which the player can fall.
const TERMINAL_VELOCITY = 700


var gravity: int = ProjectSettings.get(&"physics/2d/default_gravity")
@onready var platform_detector := $PlatformDetector as RayCast2D
#@onready var animation_player := $AnimationPlayer as AnimationPlayer
@onready var sprite := $Sprite2D as Sprite2D
#@onready var camera := $Camera as Camera2D



	
	#var direction := Input.get_axis("move_left", "move_right") * WALK_SPEED
	#velocity.x = move_toward(velocity.x, direction, ACCELERATION_SPEED * delta)

	#if not is_zero_approx(velocity.x):
		#if velocity.x > 0.0:
			#sprite.scale.x = 1.0
		#else:
			#sprite.scale.x = -1.0
			

		#if absf(velocity.x) > 0.1:
			#animation_new = "run"
		#else:
			#animation_new = "idle"1
	#else:
		#if velocity.y > 0.0:
			#animation_new = "falling"
		#else:
func _process(delta: float) -> void:
	position.x -= delta * Global.speed
