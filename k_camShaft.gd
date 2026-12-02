extends Client

func _ready() -> void:
	super()
	stats.clientAbilityInAffect = true
	player.finalScreen.trucksMulti = 7

func _init() -> void:
	clientAbility = "If you complete the game with only 1 truck multipler is 7x \n otherwise its 2x"
	
func _process(_delta: float) -> void:
	super(_delta)
	if stats.TrucksUsed >= 1:
		player.finalScreen.trucksMulti = 2
