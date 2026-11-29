extends CanvasLayer

@export_file("*.tscn") var cena_creditos: String = "res://scenes/cutscenes/credits.tscn"
@export var duracao_cutscene: float = 3.0

func _ready() -> void:
	SceneManager.cutscene_running = false
	await get_tree().create_timer(duracao_cutscene, true).timeout
	ir_para_creditos()

func ir_para_creditos() -> void:
	get_tree().paused = false
	if cena_creditos == "" or not ResourceLoader.exists(cena_creditos):
		push_error("[Win] Cena de créditos não encontrada: " + str(cena_creditos))
		return
	get_tree().change_scene_to_file(cena_creditos)
