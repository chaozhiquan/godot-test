extends Node2D

var count := 0
@onready var count_label: Label = $CanvasLayer/Center/VBox/CountLabel
@onready var logo: Sprite2D = $Logo

func _ready() -> void:
	count_label.text = "点我计数：0"

func _process(delta: float) -> void:
	logo.rotation += delta * 1.2
	logo.position.y = 120.0 + sin(Time.get_ticks_msec() / 350.0) * 14.0

func _on_button_pressed() -> void:
	count += 1
	count_label.text = "点我计数：%d" % count
