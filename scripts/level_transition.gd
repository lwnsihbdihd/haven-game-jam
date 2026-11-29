extends CanvasLayer

@onready var color_rect: ColorRect = $ColorRect
var _tween: Tween 

func _ready() -> void:
	color_rect.modulate.a = 0.0
	color_rect.mouse_filter = Control.MOUSE_FILTER_IGNORE

func _new_tween() -> void:
	if _tween and _tween.is_valid():
		_tween.kill()
	_tween = create_tween()
	_tween.set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)

func _fade_in():
	_new_tween()
	_tween.tween_property(color_rect, "modulate:a", 1, .4)
	await _tween.finished
	_tween.stop()


func _fade_out():
	_new_tween()
	_tween.tween_property(color_rect, "modulate:a", 0, .4)
	await _tween.finished
	_tween.stop()
