class_name entity

var _homeNode : Node2D
var _spawn : Vector2 = Vector2.ZERO
var _health : float = 10
var _stamina : float = 100
func _init(homeNode : Node2D) -> void:
	self._homeNode = homeNode

func damage(value : int, modifier : float):
	value = value * modifier
	_health -= value

func heal(value : int, modifier : float):
	damage(-value,modifier)

func teleportSpawn():
	if (_homeNode.is_in_group("cat")):
		#do animations
		_homeNode.UI.fadeOut(0.5)
	print("spawned")
	_homeNode.global_position = _spawn
	_homeNode.position = _spawn
	print(_homeNode.global_position)

func setSpawn(spawnLocation : Vector2):
	_spawn = spawnLocation
