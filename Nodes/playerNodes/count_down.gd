extends Control
var player
@export var Minutes: int = 5
@export var Seconds: int = 30
@onready var clockDisplay = $MarginContainer/TextEdit
var deltaHolder := 0.0
var stopTimer: bool = false
func _ready() -> void:
	player = get_tree().get_first_node_in_group("player")
func _process(delta: float) -> void:
	
	clockDisplay.text = "%02d:%02d" % [Minutes,Seconds]
	deltaHolder += delta
	if deltaHolder >= 1.0:
		Seconds -= int(deltaHolder)
		deltaHolder = fmod(deltaHolder,1.00)
	if Seconds <= 0:
		secondsToMinutes()
	if Minutes <= 0 and Seconds <= 0:
		player.finalScreen.statsShow()
func secondsToMinutes():
	Seconds = 59
	Minutes -= 1
