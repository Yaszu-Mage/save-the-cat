extends Node2D


@export var depth = -455
@onready var bottomCollider = $bottomCollider
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	bottomCollider.position.y = abs(depth)
	bottomCollider.body_entered.connect(enteredTheDepths)
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
func enteredTheDepths(body : Node2D) -> void:
	print("activated")
	if (body is CharacterBody2D):
		print("is a body")
		body.innerEntity.teleportSpawn()
		body.position = Vector2.ZERO
		#assume they need a teleport back
		pass
