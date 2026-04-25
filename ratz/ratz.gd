class_name Ratz
extends CharacterBody2D

@warning_ignore("unused_signal")
signal coin_collected()

const JUMP_VELOCITY = -725.0
## Maximum speed at which the player can fall.
const TERMINAL_VELOCITY = 700


var gravity: int = ProjectSettings.get(&"physics/2d/default_gravity")
@onready var platform_detector := $PlatformDetector as RayCast2D
#@onready var animation_player := $AnimationPlayer as AnimationPlayer
@onready var sprite := $Sprite2D as Sprite2D
@onready var jump_sound := $Jump as AudioStreamPlayer2D
#@onready var camera := $Camera as Camera2D


func _physics_process(delta: float) -> void:
	
	if Input.is_action_just_pressed("jump"):
		try_jump()
	elif Input.is_action_just_released("jump") and velocity.y < 0.0:
		# The player let go of jump early, reduce vertical momentum.
		velocity.y *= 0.6
	# Fall.
	velocity.y = minf(TERMINAL_VELOCITY, velocity.y + gravity * delta)
	
	#var direction := Input.get_axis("move_left", "move_right") * WALK_SPEED
	#velocity.x = move_toward(velocity.x, direction, ACCELERATION_SPEED * delta)

	#if not is_zero_approx(velocity.x):
		#if velocity.x > 0.0:
			#sprite.scale.x = 1.0
		#else:
			#sprite.scale.x = -1.0

	floor_stop_on_slope = not platform_detector.is_colliding()
	move_and_slide() 
	

func get_new_animation() -> String:
	var animation_new: String
	if is_on_floor():
		#if absf(velocity.x) > 0.1:
			#animation_new = "run"
		#else:
			#animation_new = "idle"
	#else:
		#if velocity.y > 0.0:
			#animation_new = "falling"
		#else:
			animation_new = "jumping"
	return animation_new


func try_jump() -> void:
	if is_on_floor():
		pass
		#jump_sound.pitch_scale = 1.0
	else:
		return
	velocity.y = JUMP_VELOCITY
	#jump_sound.play()
