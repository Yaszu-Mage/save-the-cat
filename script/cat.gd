extends CharacterBody2D


var SPEED = 0
const speedDecreaseValue = 10
const cameraLerpValue = 50.0
var maxSpeed = 300.0
const JUMP_VELOCITY = -400.0
var userInterface : UI = UI.new()
@onready var sprite = $sprite
@onready var mainCamera = $mainCamera
var innerEntity : livingEntity = livingEntity.new(self)
func _ready() -> void:
	add_child(userInterface)

func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("ui_left", "ui_right")
	animations(direction)
	if direction:
		SPEED = SPEED + speedDecreaseValue
		velocity.x = direction * SPEED
		
		
	
	else:
		SPEED = SPEED - speedDecreaseValue
		velocity.x = move_toward(velocity.x, 0, SPEED)
	SPEED = clamp(SPEED,0,maxSpeed)
	move_and_slide()


func animations(direction : float):
	#Interpret Direction
	if (direction):
		var leftLeaning = 1 - direction
		var rightLeading = -1 - direction
		var isLeft = leftLeaning == 2
		sprite.flip_h = isLeft
		var modifier = 1
		if (isLeft):
			modifier = -1
		var modulatedPosition = lerp(mainCamera.position.x,cameraLerpValue * modifier,0.01)
		print(modulatedPosition)
		mainCamera.position.x = clamp(modulatedPosition,-cameraLerpValue,cameraLerpValue)
	else:
		var modulatedPosition = lerp(mainCamera.position.x,0.0,0.2)
		print(modulatedPosition)
		mainCamera.position.x = clamp(modulatedPosition,-cameraLerpValue,cameraLerpValue)
	if !direction and velocity.y == 0:
		sprite.play("idle")
		velocity.x = move_toward(velocity.x, 0, SPEED)
		return
	if (velocity.y > 0):
		sprite.play("falling")
		return
	if (Input.is_action_pressed("ui_left") and Input.is_action_pressed("ui_right")):
		return
	sprite.play("walk")

class UI:
	extends Node
	static var subViewPort : SubViewport
	static var mainControl : Control
	func _ready() -> void:
		print("ready")
		subViewPort = $"../mainCamera/UI/UI"
		mainControl = subViewPort.get_child(0)
		self.name = "userInterfaceScript"
		subViewPort.size = get_viewport().get_visible_rect().size
		
	
	
	static func fadeOut(duration : float):
		var blackColor: ColorRect = ColorRect.new()
		mainControl.add_child(blackColor)
		blackColor.color = Color(0.0, 0.0, 0.0, 0)
		blackColor.size = subViewPort.size + subViewPort.size
		blackColor.name = "fadeOutNode"
	func _process(delta: float) -> void:
		if (mainControl.has_node("fadeOutNode")):
			var fade: Node = mainControl.get_node("fadeOutNode")
			var opacity = lerp(fade.color.a,1.0,0.5)
			fade.color.a = opacity
			if (opacity == 1):
				fade.name = "fadeInNode"
		if (mainControl.has_node("fadeInNode")):
			var fade: Node = mainControl.get_node("fadeInNode")
			var opacity = lerp(fade.color.a,0.0,0.5)
			fade.color.a = opacity
			if (opacity == 0):
				fade.queue_free()
		
			
	
