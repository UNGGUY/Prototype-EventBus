extends Node


func _on_button_pressed() -> void:
	Eventbus._publish("print",{})
