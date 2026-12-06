extends Control

@onready var sci_fi_sfx = $"../sound/sci-fi_sfx"
@onready var paper_bin_sfx = $"../sound/paper_bin_sfx"
@onready var click_1_sfx = $"../sound/click_1_sfx"
@onready var light_switch_sfx = $"../sound/light_switch_sfx"
@onready var ui_close_sfx = $"../sound/ui_close_sfx"
@onready var ui_equip_sfx = $"../sound/ui_equip_sfx"
@onready var ui_hover_sfx = $"../sound/ui_hover_sfx"
@onready var ui_open_sfx = $"../sound/ui_open_sfx"
@onready var ui_trash_paper_sfx = $"../sound/ui_trash_paper_sfx"
@onready var paper_next_sfx = $"../sound/paper_next_sfx"
@onready var attention_sfx = $"../sound/attention_sfx"

var setting = false
var if_ok_tut = false
@onready var tut_1 = $"tut/tut 1"
@onready var tut_2 = $"tut/tut 2"
@onready var tut_3 = $"tut/tut 3"
@onready var tut_4 = $"tut/tut 4"
@onready var tut_5 = $"tut/tut 5"
@onready var tut = $tut
var tut_level = 1
var time = 0
var noics_move = 0
var t = false
var color_number = 1
@onready var player_color_thing_body = $"../suff/player color"


func _on_start_button_pressed() -> void:
	get_tree().change_scene_to_file("res://levels/level 1 to 10/level 1/level 1.tscn")


func _process(delta: float) -> void:
	if t == false:
		$level_thing.hide()
	if t == true:
		$level_thing.show()
	if Input.is_action_just_pressed("ui_change"):
		$"../suff/AnimationPlayer".play("color change")
		ui_equip_sfx.pitch_scale = randf_range(0.75, 0.95)
		ui_equip_sfx.play()
		color_number += 1
	if color_number > 3:
		color_number = 1
	if color_number == 1:
		player_color_thing_body.modulate = Color(1.0, 0.0, 0.0, 1.0)
	if color_number == 2:
		player_color_thing_body.modulate = Color(0.0, 0.0, 1.0, 1.0)
	if color_number == 3:
		player_color_thing_body.modulate = Color(0.0, 1.0, 0.0, 1.0)
	noics_move += 5
	if time == 3000:
		time = -300
		noics_move = -3000
	time += 5
	$"../PointLight2D".offset.x = noics_move
	if if_ok_tut == true:
		if Input.is_action_just_pressed("next"):
			tut_level += 1
			paper_next_sfx.pitch_scale = randf_range(0.75, 0.95)
			paper_next_sfx.play()
	if if_ok_tut == false:
		tut_level = 1
	if tut_level > 6:
		tut_level = 1
	if tut_level == 1:
		tut_1.show()
		tut_2.hide()
		tut_3.hide()
		tut_4.hide()
		tut_5.hide()
	if tut_level == 2:
		tut_1.show()
		tut_2.show()
		tut_3.hide()
		tut_4.hide()
		tut_5.hide()
	if tut_level == 3:
		tut_1.show()
		tut_2.show()
		tut_3.show()
		tut_4.hide()
		tut_5.hide()
	if tut_level == 4:
		tut_1.show()
		tut_2.show()
		tut_3.show()
		tut_4.show()
		tut_5.hide()
	if tut_level == 5:
		tut_1.show()
		tut_2.show()
		tut_3.show()
		tut_4.show()
		tut_5.show()
		paper_bin_sfx.play()
		ui_trash_paper_sfx.play()
	if tut_level == 6:
		tut_1.hide()
		tut_2.hide()
		tut_3.hide()
		tut_4.hide()
		tut_5.hide()
	if if_ok_tut == true:
		tut.show()
	if if_ok_tut == false:
		tut.hide()
		tut_1.hide()
		tut_2.hide()
		tut_3.hide()
		tut_4.hide()
		tut_5.hide()
#func _on_level_choser_button_3_pressed() -> void:
#	if t == true:
#		t = false
#	if not t == true:
#		t = true

func _on_quit_button_4_pressed() -> void:
	get_tree().quit()

func _on_level_choser_button_3_toggled(toggled_on: bool) -> void:
	if t == true:
		t = false
	else:
		t = true
	ui_open_sfx.pitch_scale = randf_range(0.75, 0.95)
	ui_open_sfx.play()


func _on_level_choser_level_1_pressed() -> void:
	get_tree().change_scene_to_file("res://levels/level 1 to 10/level 1/level 1.tscn")


func _on_level_choser_level_2_pressed() -> void:
	get_tree().change_scene_to_file("res://levels/level 1 to 10/level 2/level 2.tscn")


func _on_level_choser_level_3_pressed() -> void:
	get_tree().change_scene_to_file("res://levels/level 1 to 10/level 3/level 3.tscn")


func _on_level_choser_level_4_pressed() -> void:
	get_tree().change_scene_to_file("res://levels/level 1 to 10/level 4/level 4.tscn")


func _on_level_choser_level_5_pressed() -> void:
	get_tree().change_scene_to_file("res://levels/level 1 to 10/level 5/level 5.tscn")


func _on_level_choser_level_6_pressed() -> void:
	get_tree().change_scene_to_file("res://levels/level 1 to 10/level 6/level 6.tscn")


func _on_level_choser_level_7_pressed() -> void:
	get_tree().change_scene_to_file("res://levels/level 1 to 10/level 7/level 7.tscn")


func _on_level_choser_level_8_pressed() -> void:
	get_tree().change_scene_to_file("res://levels/level 1 to 10/level 8/level 8.tscn")

func _on_level_choser_level_9_pressed() -> void:
	get_tree().change_scene_to_file("res://levels/level 1 to 10/level 9/level 9.tscn")


func _on_level_choser_level_10_pressed() -> void:
	get_tree().change_scene_to_file("res://levels/level 1 to 10/level 10/level 10.tscn")

func _on_level_choser_leve_deep_sea_pressed() -> void:
	get_tree().change_scene_to_file("res://levels/deep/deep sea/deep sea.tscn")


func _on_level_choser_leve_deep_water_pressed() -> void:
	get_tree().change_scene_to_file("res://levels/deep/deep water/deep water.tscn")
#func _on_how_to_button_5_toggled(toggled_on: bool) -> void:
#	if if_ok_tut == true:
#		if_ok_tut = false
#	if if_ok_tut == false:
#		if_ok_tut = true


func _on_how_to_button_5_pressed() -> void:
	if if_ok_tut == true:
		if_ok_tut = false
	if if_ok_tut == false:
		if_ok_tut = true
	light_switch_sfx.play()
	light_switch_sfx.pitch_scale = randf_range(0.75, 0.95)


func _on_how_to_button_5_button_down() -> void:
	print("hdfuihdsf")


func _on_setting_button_2_toggled(toggled_on: bool) -> void:
	if setting == true:
		setting = false
		light_switch_sfx.play()
		light_switch_sfx.pitch_scale = randf_range(0.75, 0.95)
	if setting == false:
		setting = true
		light_switch_sfx.play()
		light_switch_sfx.pitch_scale = randf_range(0.75, 0.95)
	light_switch_sfx.play()
	light_switch_sfx.pitch_scale = randf_range(0.75, 0.95)
