extends Resource
class_name RadioStation

@export var id: StringName = &""
@export var display_name: String = "Station"
@export var genre: String = "Mix"
@export var frequency: String = "00.0 FM"
## Optional .ogg/.wav path under res://. Empty = procedural placeholder tone.
@export var stream_path: String = ""
## Used by procedural placeholder (Hz).
@export var tone_hz: float = 220.0
@export var volume_db: float = -8.0
