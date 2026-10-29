extends Area2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	body_entered.connect(collect)
	pass # Replace with function body.


func collect(body : Node2D):
	pass
