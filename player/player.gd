extends CharacterBody2D


var walking_speed = 0
var running_speed = 1
var color_number = 1

@onready var red_color_helper = $Camera2D/color/red
@onready var blue_color_helper = $Camera2D/color/blue
@onready var green_color_helper = $Camera2D/color/green
@onready var anim = $AnimationPlayer
@onready var cam = $Camera2D
@onready var red_screen_overlay = $Camera2D/color_thing/red_thing
@onready var blue_screen_overlay = $Camera2D/color_thing/blue_thing
@onready var green_screen_overlay = $Camera2D/color_thing/green_thing
@onready var player_color_thing_body = $"player color"
@onready var player_coll = $"."
@onready var player_light = $PointLight2D
@onready var clank1 = $clank_change_color/AudioStreamPlayer
@onready var clank2 = $clank_change_color/AudioStreamPlayer2
@onready var clank3 = $clank_change_color/AudioStreamPlayer3
@onready var clank4 = $clank_change_color/AudioStreamPlayer4
@onready var wind_sound = $wind_sound/AudioStreamPlayer

@export var gravity_adder = 150
@export var walking_speed_speedy = 100
@export var runny = 2.15
@export var graivty = 0
@export var walking_speed_helper = 650
@export var jump_velocity1 = -775
@export var jump_velocity2 = -575
@export var jump_count = 0
@export var jump_max = 3
@export var time_count = 0

func _ready() -> void:
	wind_sound.volume_db = -100
#	anim.play("change_color_2")

func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity.y += graivty  * delta
		graivty += gravity_adder
	else:
		graivty = 0
		jump_count = 0

func _process(delta: float) -> void:
	jump_thing()
	color_thing_changer()
	#wlaking
	if Input.is_action_pressed("right"):
		if walking_speed < walking_speed_helper:
			walking_speed += walking_speed_speedy
		#anim.play("walking")
	if Input.is_action_pressed("left"):
		if walking_speed > -walking_speed_helper:
			walking_speed -= walking_speed_speedy
		#anim.play("walking")
	if not Input.is_action_pressed("left") and not Input.is_action_pressed("right"):
		walking_speed = 0
	velocity.x = walking_speed * running_speed
	if velocity.y == 0:
		wind_sound.volume_db = -100
		#sound_sad.volume_db = -100
		cam.position_smoothing_speed = 5.48
	if velocity.y > 2500:
		wind_sound.volume_db = -35
		cam.position_smoothing_speed = 6.68
	if velocity.y > 4250:
		wind_sound.volume_db = -10
		cam.position_smoothing_speed = 7.27
		#sound_sad.volume_db = -7
	if velocity.y > 4750:
		wind_sound.volume_db = -5
		#sound_sad.volume_db = 0
		cam.position_smoothing_speed = 20.50
		

	#runing
	if Input.is_action_pressed("run"):
		running_speed = runny
		cam.position_smoothing_speed = 7
	else:
		running_speed = 1
		cam.position_smoothing_speed = 5.0


func jump_thing():
	# Handle jump.
	if Input.is_action_just_pressed("jumpy jump") and jump_count < jump_max:
		jump_count += 1
		if jump_count == 1:
			velocity.y = jump_velocity1
			anim.play("jump")
		if jump_count == 2:
			velocity.y = jump_velocity2
			anim.play("jump")
			graivty = 0
	move_and_slide()

func color_thing_changer():
	if Input.is_action_just_pressed("color changer"):
		anim.play("change_color")
		color_number += 1
		clank1.play()
		clank2.play()
		clank3.play()
		clank4.play()
	if color_number > 3:
		color_number = 1
	if color_number == 1:
		player_color_thing_body.modulate = Color(1.0, 0.0, 0.0, 1.0)
		player_coll.collision_layer = 1
		player_coll.collision_mask = 1
		red_screen_overlay.show()
		blue_screen_overlay.hide()
		green_screen_overlay.hide()
		player_light.color = Color(1.0, 0.0, 0.0, 1.0)
		red_color_helper.position.y = -100
		blue_color_helper.position.y = 0
		green_color_helper.position.y = 0

	if color_number == 2:
		player_color_thing_body.modulate = Color(0.0, 0.0, 1.0, 1.0)
		player_coll.collision_layer = 2
		player_coll.collision_mask = 2
		red_screen_overlay.hide()
		blue_screen_overlay.show()
		green_screen_overlay.hide()
		player_light.color = Color(0.0, 0.0, 1.0, 1.0)
		red_color_helper.position.y = 0
		blue_color_helper.position.y = -100
		green_color_helper.position.y = 0

	if color_number == 3:
		player_color_thing_body.modulate = Color(0.0, 1.0, 0.0, 1.0)
		player_coll.collision_layer = 4
		player_coll.collision_mask = 4
		red_screen_overlay.hide()
		blue_screen_overlay.hide()
		green_screen_overlay.show()
		player_light.color = Color(0.0, 1.0, 0.0, 1.0)
		red_color_helper.position.y = 0
		blue_color_helper.position.y = 0
		green_color_helper.position.y = -100

var tiki_tiki = 3
