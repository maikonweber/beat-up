extends Node

enum GameState {
	MENU,
	PLAYING,
	PAUSED,
	GAME_OVER
}

signal score_changed(score: int)
signal state_changed(state: GameState)

var score: int = 0
var state: GameState = GameState.MENU

func _ready() -> void:
	print("🎮 GameManager iniciado!")

func start_game() -> void:
	score = 0
	change_state(GameState.PLAYING)

func add_score(points: int) -> void:
	score += points
	score_changed.emit(score)

func change_state(new_state: GameState) -> void:
	if state == new_state:
		return

	state = new_state
	state_changed.emit(state)

func pause_game() -> void:
	get_tree().paused = true
	change_state(GameState.PAUSED)

func resume_game() -> void:
	get_tree().paused = false
	change_state(GameState.PLAYING)

func game_over() -> void:
	change_state(GameState.GAME_OVER)
