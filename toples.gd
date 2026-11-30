extends Panel

signal diletakkan(jar, data)

const UKURAN_JAR := Vector2(200, 240)

func atur(nama: String, kapasitas: int) -> void:
	size = UKURAN_JAR
	add_theme_stylebox_override("panel", StyleBoxEmpty.new())
	$NamaLabel.position = Vector2(10, 4)
	$SisaLabel.position = Vector2(10, 28)
	for l in [$NamaLabel, $SisaLabel]:
		l.add_theme_color_override("font_color", Color("553B32"))
	$NamaLabel.text = nama + " (%d MB)" % kapasitas
	atur_sisa(kapasitas)
	kosongkan()

func atur_sisa(sisa: int) -> void:
	$SisaLabel.text = "Sisa: %d MB" % sisa

func kosongkan(sesi: int = 1) -> void:
	_pasang("toples_kosong.png", sesi)

func atur_isi(nomor: int, sesi: int = 1) -> void:
	_pasang("toples_isi_%d.png" % nomor, sesi)

func _pasang(nama_file: String, sesi: int) -> void:
	var t = Game.cari_gambar(nama_file, sesi)
	if t != null:
		$Gambar.texture = t

func _can_drop_data(_pos, data) -> bool:
	return data is Dictionary and data.has("ukuran")

func _drop_data(_pos, data) -> void:
	diletakkan.emit(self, data)
