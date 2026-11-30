extends Panel

const UKURAN := Vector2(180, 180)

var nama := "P1"
var ukuran := 96
var tekstur: Texture2D

func atur(n: String, u: int, sesi : int = 1) -> void:
	nama = n
	ukuran = u
	size = UKURAN
	add_theme_stylebox_override("panel", StyleBoxEmpty.new())
	$Label.position = Vector2(50, UKURAN.y - 35)
	$Label.text = nama + "\n" + str(ukuran) + " MB"
	var t = Game.cari_gambar("kue_%d.png" % n.substr(1).to_int(), sesi)
	if t != null:
		tekstur = t
	$TextureRect.texture = tekstur

func _get_drag_data(_pos):
	var preview = Control.new()
	var gambar = TextureRect.new()
	gambar.texture = tekstur
	gambar.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	gambar.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	gambar.size = UKURAN
	gambar.position = -UKURAN / 2.0
	preview.add_child(gambar)
	set_drag_preview(preview)
	return {"nama": nama, "ukuran": ukuran}
