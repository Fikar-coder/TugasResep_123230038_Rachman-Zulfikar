# ResepKu - Aplikasi Resep Masakan

Tugas Praktikum Mobile IF-B — Aplikasi Flutter bertema resep masakan.

## 📱 Fitur

- **Autentikasi** — Register & Login dengan penyimpanan lokal SharedPreferences, Logout dari AppBar
- **Home Page** — GridView daftar resep dari TheMealDB API, filter per kategori, loading indicator
- **Detail Page** — Foto, nama, kategori, negara, daftar bahan, instruksi memasak, tombol favorit
- **Favorit** — Simpan & hapus favorit menggunakan Hive (persisten setelah app ditutup)

## 🛠️ Teknologi

| Package | Versi | Kegunaan |
|---|---|---|
| `http` | ^1.2.0 | HTTP request ke TheMealDB API |
| `shared_preferences` | ^2.2.2 | Simpan data autentikasi lokal |
| `hive_flutter` | ^1.1.0 | Database lokal untuk favorit (persisten) |
| `cached_network_image` | ^3.3.1 | Cache gambar dari internet |
| `path_provider` | ^2.1.2 | Akses direktori file sistem |

## 🚀 Cara Menjalankan

```bash
# 1. Clone repositori
git clone https://github.com/username/TugasResep_NIM_Nama.git
cd TugasResep_NIM_Nama

# 2. Install dependencies
flutter pub get

# 3. Jalankan aplikasi
flutter run
```

## 📂 Struktur Proyek

```
lib/
├── main.dart                  # Entry point, inisialisasi Hive
├── models/
│   ├── meal.dart              # Model Meal + HiveType
│   └── meal.g.dart            # Generated Hive adapter
├── services/
│   ├── auth_service.dart      # Login, Register, Logout (SharedPreferences)
│   ├── meal_service.dart      # Fetch API TheMealDB
│   └── favorite_service.dart  # CRUD favorit (Hive)
└── pages/
    ├── login_page.dart        # Halaman Login
    ├── register_page.dart     # Halaman Register
    ├── main_page.dart         # Scaffold + BottomNavigationBar
    ├── home_page.dart         # GridView resep
    ├── detail_page.dart       # Detail resep + toggle favorit
    └── favorite_page.dart     # Daftar favorit
```

## 🌐 API

Base URL: `https://www.themealdb.com/api/json/v1/1/`

| Endpoint | Kegunaan |
|---|---|
| `/filter.php?c={category}` | Daftar resep per kategori |
| `/lookup.php?i={id}` | Detail resep berdasarkan ID |

## 📋 Checklist Tugas

- [x] Register (username, password, konfirmasi password)
- [x] Login dengan validasi
- [x] Data akun disimpan di SharedPreferences
- [x] Logout dari AppBar → hapus sesi → redirect ke Login
- [x] Home Page dengan GridView (gambar + nama)
- [x] Loading indicator saat fetch API
- [x] BottomNavigationBar (Home & Favorit)
- [x] Detail Page dengan fetch ulang ke API via ID
- [x] Button favorit dengan perubahan tampilan sesuai state
- [x] Favorite Page dengan Hive (persisten)
- [x] Hapus item dari Favorit
- [x] Klik favorit → Detail Page
