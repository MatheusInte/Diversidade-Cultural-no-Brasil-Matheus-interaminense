extends Button

# Carregamento das imagens
const ICONE_COM_SOM = preload("res://assets/buttons/off_sound.png")
const ICONE_SEM_SOM = preload("res://assets/buttons/on_sound.png")

func _ready() -> void:
	# 1. Conecta ao sinal do gerente
	# Sempre que o AudioManager emitir "som_alterado", roda a função "atualizar_visual" deste botão
	AudioManager.som_alterado.connect(atualizar_visual)
	
	# 2. Define o visual inicial
	atualizar_visual(AudioManager.esta_mutado())

func _on_pressed() -> void:
	# Quando clica, apenas pede para o gerente alternar
	AudioManager.alternar_som()

# Função que só cuida da aparência
func atualizar_visual(esta_mutado: bool) -> void:
	if esta_mutado:
		icon = ICONE_SEM_SOM
	else:
		icon = ICONE_COM_SOM


func _on_toggled(toggled_on: bool) -> void:
	pass # Replace with function body.
