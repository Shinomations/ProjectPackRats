extends Marker3D
#Doesnt matter if boxes are ressurected this number will always stay the same
var objectsDestroyed: int = 0
#Counts if teleported
var objectsMoved: int = 0
#Even when unloaded this stays
var objectsLoaded: int = 0
#even when reloaded this stays
var objectsUnloaded: int = 0
#Global preset starting counts
@export var globalDoorCount: int = 0
@export var globalBoxCount: int = 0
#unit collecting
var speedPackedUnits = []
var destroyedUnits = []
var cashedUnits = []
var doorsOpened = []
#End game test
var allDoorsOpen: bool = false
var truckIsFull: bool = false
var clientAbilityInAffect: bool = false

#client specific test
var TrucksUsed: int = 0
