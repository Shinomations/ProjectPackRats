extends StaticBody3D

var canBeOpened: bool = false
var tween
var openDore = Vector3(0.0, deg_to_rad(90.0),0.0)
var opened: bool = false
@export var boxesInThisRoom: Array[Node3D] = []
func open():
	#shouldnt work unless openable is true
	if canBeOpened == false:
		return
	#spawn things in room
	for i in boxesInThisRoom:
		i.beginRandom()
	#shut off rest of doors if any
	for i in get_tree().get_nodes_in_group("doors"):
		i.canBeOpened = false
	#remove this door when done
	if canBeOpened == false:
		tween = create_tween()
		tween.tween_property(self, "rotation", openDore,0.5)
		opened = true
		canBeOpened = false
