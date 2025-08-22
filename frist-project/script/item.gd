extends Area2D

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		print("+1 coin")
		queue_free()

@onready var sprite = $AnimatedSprite2D

# variable untuk simpan jenis item (Banana, Kiwi, dst)
var item_type = ""

func _ready():
	randomize() # supaya hasil random beda tiap main game

	# daftar animasi yang udah kamu bikin di SpriteFrames
	var items = ["Banana", "Kiwi"]

	# pilih salah satu secara acak
	item_type = items[randi() % items.size()]

	# mainkan animasi sesuai hasil random
	sprite.play(item_type)
