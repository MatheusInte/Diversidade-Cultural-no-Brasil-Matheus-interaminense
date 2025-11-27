extends Node

# Sinal para avisar qualquer um interessado que o som mudou
signal som_alterado(esta_mutado)

var master_bus_index : int

func _ready() -> void:
	# Pega o índice do canal Master
	master_bus_index = AudioServer.get_bus_index("Master")

# Função que o botão vai chamar
func alternar_som() -> void:
	# 1. Verifica estado atual
	var esta_mutado = AudioServer.is_bus_mute(master_bus_index)
	
	# 2. Inverte o estado
	var novo_estado = not esta_mutado
	AudioServer.set_bus_mute(master_bus_index, novo_estado)
	
	# 3. Avisa a todos (emite o sinal)
	emit_signal("som_alterado", novo_estado)

# Função útil para saber o estado atual sem mexer em nada
func esta_mutado() -> bool:
	return AudioServer.is_bus_mute(master_bus_index)
