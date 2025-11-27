extends Button

const ICON_OFF = preload("res://assets/buttons/off_sound.png")
const ICON_ON = preload("res://assets/buttons/on_sound.png")

@onready var audio = $AudioStreamPlayer2D
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	icon = ICON_OFF
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_pressed() -> void:
	if audio.playing:
		audio.stop()
		icon = ICON_ON
	else:
		audio.play()
		icon = ICON_OFF
