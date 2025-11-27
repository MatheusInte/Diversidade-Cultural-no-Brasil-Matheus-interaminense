extends Node2D
@onready var video_player: VideoStreamPlayer = $VideoStreamPlayer
@onready var btn_pause: Button = $video_button

@onready var icone_pause = preload("res://icons/icon-pause.svg")
@onready var icone_start = preload("res://icons/icon-start.svg")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass



func _on_video_button_pressed() -> void:
	if not video_player.is_playing():
		video_player.play()
		video_player.paused = false
		btn_pause.icon = icone_pause
		btn_pause.text = "Pausar Vídeo"
	else:
		video_player.paused = !video_player.paused
		if video_player.paused:
			btn_pause.icon = icone_start
			btn_pause.text = "Iniciar Vídeo"
		else:
			btn_pause.icon = icone_pause
			btn_pause.text = "Pausar Vídeo"
