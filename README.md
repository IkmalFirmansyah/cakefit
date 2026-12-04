# CakeFit

Game puzzle edukasi untuk memahami algoritma alokasi memori **First Fit**, **Best Fit**, dan **Worst Fit** dengan analogi cupcake dan toples.

Final Project Mata Kuliah Sistem Operasi, Ganjil 2026/2027
Program Studi Informatika, Universitas Siliwangi
Dosen Pengampu: Muhammad Sidik Asyaky, S.T., M.T.

## Deskripsi

CakeFit adalah game yang memvisualisasikan cara kerja algoritma alokasi memori berurutan pada sistem operasi. Toples diibaratkan sebagai blok memori dan cupcake sebagai proses yang meminta memori, masing-masing dengan ukuran dalam MB. Pemain menyeret cupcake ke toples yang sesuai dengan algoritma yang aktif pada level tersebut.

Cara kerja algoritma di dalam game:

- **First Fit**: toples pertama (dari kiri) yang sisa kapasitasnya cukup.
- **Best Fit**: toples dengan sisa kapasitas terkecil yang masih cukup.
- **Worst Fit**: toples dengan sisa kapasitas terbesar.

Game memiliki 5 level. Level 1 sampai 3 melatih satu algoritma, sedangkan Level 4 dan 5 menggabungkan beberapa algoritma secara berurutan dengan data yang sama sehingga hasil penempatannya bisa dibandingkan. Penempatan yang benar mengurangi sisa kapasitas toples, sedangkan penempatan yang salah ditolak dengan pesan petunjuk.

Dibuat dengan Godot Engine 4.7 (GDScript).

## Cara Instalasi

Prasyarat: [Godot Engine 4.7](https://godotengine.org/download) dan Git.

```bash
git clone https://github.com/IkmalFirmansyah/cakefit.git
```

Buka Godot, pilih **Import**, arahkan ke file `project.godot` di folder `cakefit`, lalu klik **Import & Edit**. Jalankan game dengan menekan **F5**.

## Cara Penggunaan

1. Di menu utama, pilih **Play** untuk mulai bermain, **Setting** untuk mengatur volume, atau **About** untuk melihat cara bermain.
2. Perhatikan label di kiri atas yang menampilkan level, algoritma aktif, dan nomor cupcake.
3. Seret cupcake ke toples yang sesuai dengan aturan algoritma.
4. Jika benar, cupcake berikutnya muncul. Jika salah, muncul pesan "Salah! Pakai aturan ..." dan pemain bisa mencoba lagi.
5. Setelah semua cupcake terpasang, pilih **Lanjut** ke level berikutnya atau **Menu**. Tombol **Reset** mengulang level.

## Anggota Tim

| No | Nama | NPM | Peran |
|:-:|---|---|---|
| 1 | Aulia Nur Majid (Ketua) | 257006111029 | Design, pembuatan laporan dan slide presentasi |
| 2 | Ikmal Firmansyah | 257006111013 | Game development, pembuatan video demo |
| 3 | Zahra Rahma Husnia | 257006111030 | Design, pembuatan laporan |
| 4 | Natasya Ibnaty Salsabila | 257006111033 | Design, pembuatan laporan |
| 5 | Akmal Rijaludin | 257006111043 | Game development, pembuatan video demo |
| 6 | Farrel Adelard Vicksian | 257006111044 | Game development, pengujian, musik latar, video demo |

Rincian kontribusi lengkap ada di laporan proyek dan riwayat commit repositori.

## Tautan

- Video demo: [Google Drive](https://drive.google.com/drive/folders/15-tY1hfX40e0rMLcfLfdSRBLMPauzUis)
- Laporan proyek: `[isi tautan]`

## Lisensi dan Penggunaan AI

- Menggunakan Godot Engine (MIT) dan font 04B_30. Musik latar: `[isi sumber]`.
- Aset visual dirancang dengan Figma dan sebagian dibantu AI generatif (ChatGPT, Gemini). AI juga dipakai untuk membantu debugging dan merapikan laporan.
