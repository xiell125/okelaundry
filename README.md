# OKE Laundry — Sistem Pelacakan & Pengelolaan Pesanan

Sistem informasi berbasis web untuk **OKE Laundry** yang membantu pelanggan melacak pesanan via nomor resi dan membantu admin mengelola data pelanggan, kurir, dan order. Dibangun untuk mendukung penelitian Tugas Akhir berjudul *"Implementasi Sistem Informasi Pelacakan dan Pengelolaan Pesanan Laundry Berbasis Web Menggunakan Metode Rapid Application Development (RAD) Studi Kasus pada OKE Laundry"*.

## Tech Stack

- **Framework**: Laravel 12 (PHP 8.3)
- **Database**: MySQL 8 (Laragon)
- **Frontend**: Blade + Vite + Tailwind CSS v4
- **Peta**: Leaflet.js + OpenStreetMap (Nominatim untuk geocoding)
- **Perhitungan jarak**: algoritma Haversine (≤ 2 km gratis ongkir, > 2 km berbayar)

## Fitur Utama

### Pelanggan
- Lacak pesanan via nomor resi (real-time, polling tiap 10 detik)
- Status proses: Jemput → Proses (Cuci/Kering/Setrika) → Antar → Selesai
- Riwayat status ber-timestamp (timeline)
- Peta lokasi dengan radius gratis ongkir
- CTA WhatsApp ke admin

### Admin
- Login dengan autentikasi Laravel
- Dashboard statistik (order hari ini, total, sedang proses, selesai, total ongkir)
- CRUD pelanggan + penentuan titik lokasi via klik peta atau **GPS perangkat**
- CRUD kurir
- CRUD order dengan auto-generate nomor resi format `OKL-YYYYMMDD-xxx`
- Tombol **Kirim WA** per order untuk update status pelanggan otomatis
- Rekap pesanan per pelanggan + ringkasan status
- Halaman error custom (404, 403, 419, 500, 503) dengan brand OKE Laundry

## Struktur Database (ERD ringkas)

```
users (id, name, email, password, role)
   └─ orders (user_id)

customers (id, name, phone, address, latitude, longitude)
   └─ orders (customer_id)

couriers (id, name, phone)
   └─ orders (courier_id)

order_statuses (id, status_name)         # jemput, proses, antar, selesai, ditolak
   └─ orders (status_id)

orders (
  id, receipt_number (unique), customer_id, status_id, user_id, courier_id,
  order_date, distance, shipping_cost, note, process_stage,
  created_at, updated_at
)
   └─ order_status_histories (order_id, status_name, process_stage, created_at)
```

## Cara Install (Lokal — Laragon)

### Prasyarat
- Laragon (PHP 8.3 + MySQL 8)
- Node.js 18+ & npm
- Composer (sudah ada di Laragon)

### Langkah
```bash
# 1. Clone / extract project ke folder www Laragon
# Lokasi default: C:\laragon\www\Laundry Rapid Application Development

# 2. Install dependency PHP
composer install

# 3. Install dependency frontend
npm install

# 4. Salin .env dan generate APP_KEY (kalau belum ada)
copy .env.example .env
php artisan key:generate

# 5. Sesuaikan .env (pastikan MySQL):
#    DB_CONNECTION=mysql
#    DB_HOST=127.0.0.1
#    DB_PORT=3306
#    DB_DATABASE=db_okelaundry
#    DB_USERNAME=root
#    DB_PASSWORD=

# 6. Buat database di phpMyAdmin/MySQL:
#    CREATE DATABASE db_okelaundry;

# 7. Jalankan migration + seeder
php artisan migrate --seed

# 8. Jalankan dev server (pilih salah satu)
php artisan serve         # backend → http://127.0.0.1:8000
npm run dev               # frontend Vite (opsional, untuk asset Tailwind)
```

Buka **http://127.0.0.1:8000** untuk halaman pelanggan, dan **http://127.0.0.1:8000/login** untuk admin.

## Deploy ke Production (okelaundry.my.id — cPanel)

Panduan lengkap: **[DEPLOY.md](DEPLOY.md)** (step-by-step cPanel).

Ringkas:

1. `npm run build`
2. Buat ZIP: `powershell -File deploy/prepare-cpanel-zip.ps1` → upload `okelaundry-cpanel.zip` via File Manager
3. cPanel → **Domains** → document root ke folder **`public/`**
4. **MySQL® Databases** → buat DB + user → isi `.env` (lihat `deploy/env.production.example`)
5. **Terminal** → `php artisan key:generate`, `storage:link`, `migrate --force`, `config:cache`
6. **SSL/TLS** + **Cron Jobs** (scheduler)
7. Ganti password admin setelah live

## Akun Default (dari seeder)

| Peran | Email | Password |
|---|---|---|
| Admin | `fariss@okelaundry.com` | `password` |

> **Penting**: ganti password ini sebelum deploy ke server publik.

## Backup & Restore Database

### Backup manual
```bash
php artisan db:backup
# atau dengan retensi kustom (default 14 file terbaru)
php artisan db:backup --keep=30
```
Hasil backup tersimpan di `storage/app/backups/` dengan nama `db_okelaundry_YYYYMMDD_HHMMSS.sql`.

### Backup otomatis (terjadwal)
Sudah dijadwalkan harian pukul **02:00** lewat Laravel Scheduler. Aktifkan dengan menambah satu cron entry / Windows Task Scheduler:

**Windows (Task Scheduler) — perintahnya:**
```
"C:\laragon\bin\php\php-8.3.28-Win32-vs16-x64\php.exe" "C:\laragon\www\Laundry Rapid Application Development\artisan" schedule:run
```
Set trigger: tiap menit. Laravel sendiri yang memutuskan kapan command-nya jalan.

**Linux/Mac (crontab):**
```
* * * * * cd /path/to/project && php artisan schedule:run >> /dev/null 2>&1
```

### Restore dari backup
```bash
# Windows (Laragon) — sesuaikan path mysql.exe & nama file
"C:\laragon\bin\mysql\mysql-8.4.3-winx64\bin\mysql.exe" -u root db_okelaundry < storage\app\backups\db_okelaundry_YYYYMMDD_HHMMSS.sql

# Linux/Mac
mysql -u root -p db_okelaundry < storage/app/backups/db_okelaundry_YYYYMMDD_HHMMSS.sql
```

> Tip: sebelum restore, **drop & create ulang** database supaya bersih dari data lama. Hati-hati di production.

## Struktur Folder Penting

```
app/
  Http/Controllers/       # LoginController, CustomerController, CourierController,
                          # OrderController, TrackingController
  Models/                 # User, Customer, Courier, Order, OrderStatus, OrderStatusHistory
  Console/Commands/       # DatabaseBackup
resources/views/
  auth/login.blade.php
  admin/dashboard.blade.php
  customer/tracking.blade.php
  errors/                 # 404, 403, 419, 500, 503 + layout
database/
  migrations/             # users, customers, couriers, order_statuses, orders, order_status_histories
  seeders/DatabaseSeeder.php
routes/
  web.php                 # public + admin routes
  console.php             # schedule backup harian
storage/app/backups/      # output mysqldump
```

## Aturan Bisnis Inti

- **Ongkir**: jarak (Haversine) ≤ 2 km = gratis; > 2 km = `(jarak − 2) × 3500` (dibulatkan).
- **Status**: `jemput` → `proses` → `antar` → `selesai`. State `ditolak` di luar alur.
- **Tahap proses (process_stage)**: hanya berlaku saat status = `proses` (cuci / kering / setrika).
- **Riwayat status** dicatat otomatis tiap kali status atau tahap berubah (tabel `order_status_histories`).
- **Validasi nomor HP**: format Indonesia (`08...`, `+628...`, `628...`) di backend & frontend.

## Pengujian

- **Black Box Testing**: tabel test case per fungsi (login, CRUD pelanggan/kurir/order, tracking, perhitungan ongkir, validasi).
- **User Acceptance Testing (UAT)**: kuesioner singkat ke pemilik dan pelanggan setelah uji coba sistem.

## Lisensi

Kode aplikasi ini ditulis untuk keperluan Tugas Akhir/skripsi di **STT Terpadu Nurul Fikri**. Framework Laravel sendiri berlisensi MIT (lihat `vendor/laravel/framework/LICENSE.md`).

## Kontributor

- **Muhammad Rahman Hakim** — 0110122104, Program Studi Sistem Informasi
