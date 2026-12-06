extends Control


@onready var sound_click = $"../pause_ui_sound/AudioStreamPlayer"
@onready var anim = $"../AnimationPlayer"
@onready var itself = $"."
var t = false

func _ready() -> void:
	itself.hide()

func _process(delta: float) -> void:
	if Input.is_action_just_pressed("pause"):
		get_tree().paused = true
		itself.show()
		anim.play("pause")
		

func gone():
	itself.hide()


func _on_unpause_toggled(toggled_on: bool) -> void:
	itself.hide()
	get_tree().paused = false
	sound_click.play()

func _on_setting_pressed() -> void:
	pass # Replace with function body.
	sound_click.play()


func _on_quit_pressed() -> void:
	get_tree().quit()
