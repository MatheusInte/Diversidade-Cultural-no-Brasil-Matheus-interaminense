extends TextureButton

# --- CONFIGURAÇÃO ---
# Arraste suas imagens para a pasta do projeto e copie o caminho delas aqui
# (Clique com botão direito na imagem na aba FileSystem > Copy Path)
const IMAGEM_1 = preload("res://assets/elements/protagonist4.png")
const IMAGEM_2 = preload("res://assets/elements/protagonist4_inverted.png")

func _ready():
	# Começa sempre com a Imagem 1
	texture_normal = IMAGEM_1

func _on_pressed():
	# Lógica simples de troca (Toggle)
	
	# Se a imagem atual for a 1, muda para a 2
	if texture_normal == IMAGEM_1:
		texture_normal = IMAGEM_2
		print("Mudou para Imagem 2")
		
	# Caso contrário (se for a 2), volta para a 1
	else:
		texture_normal = IMAGEM_1
		print("Mudou para Imagem 1")
