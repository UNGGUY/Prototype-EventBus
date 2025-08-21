extends Node
class_name Consumer


func _ready() -> void:
	Eventbus._subscriber("print",self,"hello")
	

func hello(data:Dictionary) -> void:
	print("hello")
