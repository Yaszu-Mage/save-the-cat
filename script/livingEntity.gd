class_name livingEntity extends entity

var _homeNode : Node2D
var _spawn : Vector2 = Vector2.ZERO
var _health : float = 3
func _init(homeNode : Node2D) -> void:
	self._homeNode = homeNode

func damage(value : float, modifier : float):
	value = value * modifier
	_health -= value

func heal(value : int, modifier : float):
	damage(-value,modifier)

func teleportSpawn():
	if (_homeNode.is_in_group("cat")):
		#do animations
		_homeNode.UI.fadeOut(0.5)
		await _homeNode.get_tree().create_timer(0.1).timeout
	_homeNode.global_position = _spawn
	_homeNode.position = _spawn

func setSpawn(spawnLocation : Vector2):
	_spawn = spawnLocation
