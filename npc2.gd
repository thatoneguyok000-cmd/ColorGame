extends Sprite2D

var idk = false


func _ready() -> void:
	idk = false

func _process(delta: float) -> void:
	if idk == true:
		$cycn.show()
	else:
		$cycn.hide()


func _on_area_2d_body_entered(body: Node2D) -> void:
	idk = true


func _on_area_2d_body_exited(body: Node2D) -> void:
	idk = false
