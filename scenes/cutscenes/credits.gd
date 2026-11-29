extends CanvasLayer

@export_file("*.tscn") var cena_menu: String = "res://scenes/mainmenu.tscn"
@export var duracao_creditos: float = 6.0
@export var permitir_pular: bool = true

var ja_saiu: bool = false

func _ready() -> void:
	SceneManager.cutscene_running = false
	await get_tree().create_timer(duracao_creditos, true).timeout
	voltar_para_menu()

func _unhandled_input(event: InputEvent) -> void:
	if not permitir_pular or ja_saiu:
		return
		
	if event.is_action_pressed("ui_accept") or event.is_action_pressed("ui_cancel"):
		voltar_para_menu()

func voltar_para_menu() -> void:
	if ja_saiu:
		return
	ja_saiu = true
	get_tree().paused = false
	
	if cena_menu == "" or not ResourceLoader.exists(cena_menu):
		push_error("[Credits] Cena do menu não encontrada: " + str(cena_menu))
		return
		
	Audio.parar()
	get_tree().change_scene_to_file(cena_menu)
