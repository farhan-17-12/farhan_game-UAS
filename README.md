# Free Game Explorer (`game_app`)

Aplikasi katalog permainan gratis berbasis **Flutter** dan **Dart** yang mengonsumsi data dari **FreeToGame REST API**. Proyek ini dikembangkan sebagai pemenuhan tugas Praktikum Pemrograman Mobile dari tahap **Ujian Tengah Semester (UTS)** hingga **Ujian Akhir Semester (UAS)**.

---

## Identitas Mahasiswa
* **Nama:** Achmad Farhan Maulana
* **NIM:** 240605110058
* **Program Studi:** Teknik Informatika – UIN Maulana Malik Ibrahim Malang
* **Dosen Pengampu:** A'la Syauqi, M.Kom

---

## Ringkasan Pengembangan (UTS ke UAS)

| Aspek | Versi UTS | Versi UAS |
| :--- | :--- | :--- |
| **Arsitektur Folder** | 3 folder dasar (`models`, `screens`, `services`) | Pola **MVVM** (`model`, `view`, `viewmodel`) |
| **Jumlah Halaman** | 2 Halaman (List & Detail) | 4 Halaman (`Home`, `Explore`, `Favorit`, dan `Detail`) dengan `BottomNavigationBar` |
| **Pengambilan Data API** | Fetch statis seluruh daftar game (`/api/games`) | Fetch dinamis berdasarkan filter **Platform** & **Kategori** (`?platform=...&category=...`) serta detail spesifikasi (`/api/game?id=...`) |
| **Informasi Detail** | Deskripsi singkat, developer, publisher, tanggal rilis | Ditambahkan **Minimum System Requirements** (OS, Processor, Memory, Graphics, Storage) dan galeri screenshot |
| **Penyimpanan Lokal** | Belum tersedia | Penyimpanan koleksi **Game Favorit** secara persisten menggunakan `shared_preferences` |
| **Notifikasi** | Belum tersedia | Notifikasi sistem Android (`flutter_local_notifications`) dan `SnackBar` saat menambahkan game favorit |

---

## Fitur Utama Aplikasi

1. **Saran Game Gratis (`Home`):** Menampilkan daftar katalog game gratis secara dinamis lengkap dengan thumbnail, judul, genre, platform, serta tombol ikon hati untuk menyimpan atau menghapus favorit.
2. **Filter & Pencarian Dinamis (`Explore`):** Pencarian judul game secara *real-time* serta dropdown filter dinamis ke REST API berdasarkan **Platform** (`ALL`, `PC`, `BROWSER`) dan **Kategori** (`MMORPG`, `Shooter`, `Strategy`, `MOBA`, `Racing`, `Sports`).
3. **Detail Informasi & Spesifikasi (`Detail`):** Menyajikan rincian game beserta spesifikasi minimum perangkat yang dibutuhkan dan galeri screenshot.
4. **Koleksi Game Favorit (`Favorit`):** Menyimpan daftar game favorit pengguna ke penyimpanan lokal perangkat agar tetap tersimpan meskipun aplikasi ditutup.
5. **Notifikasi Interaktif:** Mengirimkan notifikasi lokal Android setiap kali pengguna menyimpan game baru ke daftar favorit.

---

## Struktur Proyek (`lib/`)

```text
lib/
├── model/
│   ├── detailgame.dart         # Model data detail & spesifikasi minimum game
│   ├── detailgame.g.dart       # File serialisasi JSON otomatis
│   └── game.dart               # Model data daftar game + metode toJson()
├── view/
│   ├── detail.dart             # Halaman detail informasi & spesifikasi sistem
│   ├── explore.dart            # Halaman pencarian & filter dinamis (Platform & Kategori)
│   ├── favorite.dart           # Halaman daftar game favorit tersimpan
│   └── home.dart               # Halaman utama Saran Game Gratis + tombol favorit
├── viewmodel/
│   ├── favorite_viewmodel.dart # Logika SharedPreferences & Local Notification
│   └── fetchgame.dart          # Service HTTP GET dinamis ke FreeToGame REST API
└── main.dart                   # Entry point, inisialisasi notifikasi & BottomNavigationBar
