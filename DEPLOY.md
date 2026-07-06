# Deploy OKE Laundry ke cPanel → okelaundry.my.id

Panduan step-by-step untuk hosting **cPanel** (shared hosting).

---

## Ringkasan alur

1. Siapkan file di lokal (build + zip)
2. Upload & extract di cPanel
3. Buat database MySQL
4. Buat file `.env`
5. Jalankan perintah Laravel (Terminal cPanel)
6. Atur document root ke folder `public/`
7. Aktifkan SSL + cron
8. Tes live

---

## A. Siapkan di komputer (Laragon)

### 1. Build asset (wajib)

```powershell
cd "C:\laragon\www\Laundry Rapid Application Development"
npm run build
```

Pastikan folder `public/build/` ada isinya.

### 2. Backup database (opsional, kalau mau pindah data lokal)

Nyalakan **MySQL** di Laragon, lalu:

```powershell
php artisan db:backup
```

File ada di `storage/app/backups/db_okelaundry_*.sql` → import lewat phpMyAdmin.

Kalau belum ada data penting, cukup `migrate --seed` di server (data demo + admin).

### 3. Buat ZIP untuk upload

**Jangan ikutkan:** `node_modules/`, `.env`, `.git/`

**Wajib ikut:** `vendor/`, `public/build/`, seluruh source code.

Cara cepat di PowerShell (dari folder project):

```powershell
Compress-Archive -Path app,bootstrap,config,database,deploy,public,resources,routes,storage,artisan,composer.json,composer.lock,DEPLOY.md,README.md -DestinationPath okelaundry-deploy.zip -Force
```

> Jika `vendor/` terlalu besar, upload tanpa vendor lalu jalankan `composer install` di Terminal cPanel.

---

## B. Upload ke cPanel

### 1. Login cPanel

Buka panel hosting → login dengan akun cPanel.

### 2. Cek domain

Pastikan **okelaundry.my.id** sudah terdaftar di:
**Domains** → lihat document root-nya (contoh: `/home/username/okelaundry.my.id`)

### 3. Upload ZIP

1. Buka **File Manager**
2. Masuk ke folder document root domain (atau satu level di atasnya — lihat bagian C)
3. **Upload** → pilih `okelaundry-deploy.zip`
4. Klik kanan ZIP → **Extract**
5. Hapus file ZIP setelah extract

---

## C. Struktur folder (pilih salah satu)

### Opsi 1 — Document root langsung ke `public/` (disarankan)

Struktur di server:

```
/home/username/okelaundry.my.id/
├── app/
├── bootstrap/
├── public/          ← document root domain mengarah ke sini
├── ...
└── .env
```

**Ubah document root:**
1. cPanel → **Domains** → **okelaundry.my.id** → **Manage**
2. **Document Root** → arahkan ke: `/home/username/okelaundry.my.id/public`
3. Save

### Opsi 2 — Document root tidak bisa diubah

Jika document root tetap `public_html` dan isinya harus di root domain:

1. Isi `public_html` dengan isi folder **`public/`** (index.php, .htaccess, build/, dll.)
2. Edit **`public_html/index.php`** — sesuaikan path ke folder Laravel di atasnya:

```php
// Ganti baris require autoload & bootstrap, contoh:
require __DIR__.'/../laravel/vendor/autoload.php';
$app = require_once __DIR__.'/../laravel/bootstrap/app.php';
```

(Sesuaikan `../laravel` dengan path folder project kamu.)

Atau salin `deploy/htaccess-root.example` ke `.htaccess` di folder parent jika struktur standar Laravel utuh.

---

## D. Database MySQL (cPanel)

### 1. Buat database

cPanel → **MySQL® Databases**

1. **Create New Database** → misal: `okelaundry_db`
   - Nama penuh biasanya: `username_okelaundry_db`
2. **Create User** → buat user + password kuat
3. **Add User To Database** → centang **ALL PRIVILEGES**

Catat 4 nilai ini:

| Variabel `.env` | Contoh cPanel |
|---|---|
| `DB_HOST` | `localhost` |
| `DB_DATABASE` | `username_okelaundry_db` |
| `DB_USERNAME` | `username_okelaundry_user` |
| `DB_PASSWORD` | (password yang dibuat) |

### 2. Import data

**Opsi A — Import file SQL (disarankan, sudah disertakan di ZIP)**

File: **`deploy/okelaundry_hosting.sql`** (dump lengkap dari database lokal).

1. cPanel → **phpMyAdmin**
2. Pilih database hosting (kosong)
3. Tab **Import** → pilih `deploy/okelaundry_hosting.sql` → **Go**

> Setelah import, **tidak perlu** `php artisan migrate --seed` lagi (kecuali mau data fresh).

**Opsi B — Fresh install (Terminal)**

```bash
cd ~/okelaundry.my.id
php artisan migrate --seed --force
```

Admin default: `fariss@okelaundry.com` / `password`

---

## E. File `.env` di server

### 1. Buat file

File Manager → folder project → **+ File** → nama: `.env`

### 2. Isi (salin dari `deploy/env.production.example`)

```env
APP_NAME="OKE Laundry"
APP_ENV=production
APP_KEY=
APP_DEBUG=false
APP_URL=https://okelaundry.my.id

DB_CONNECTION=mysql
DB_HOST=localhost
DB_PORT=3306
DB_DATABASE=username_okelaundry_db
DB_USERNAME=username_okelaundry_user
DB_PASSWORD=password_kamu

SESSION_DRIVER=database
SESSION_SECURE_COOKIE=true
FILESYSTEM_DISK=public
CACHE_STORE=database
```

Ganti `DB_*` dengan nilai dari cPanel.

### 3. Generate APP_KEY

cPanel → **Terminal** (atau SSH):

```bash
cd ~/okelaundry.my.id
php artisan key:generate
```

---

## F. PHP & perintah Laravel

### 1. Versi PHP

cPanel → **MultiPHP Manager** → pilih domain **okelaundry.my.id** → **PHP 8.3** (minimal 8.3)

cPanel → **Select PHP Version** / **PHP Extensions** → aktifkan:
`pdo_mysql`, `mbstring`, `openssl`, `fileinfo`, `gd`, `curl`, `zip`

### 2. Perintah deploy (Terminal cPanel)

```bash
cd ~/okelaundry.my.id

# Jika vendor belum di-upload:
composer install --no-dev --optimize-autoloader

php artisan storage:link
php artisan migrate --force
php artisan config:cache
php artisan route:cache
php artisan view:cache
```

### 3. Permission folder

Di File Manager, klik kanan folder → **Change Permissions**:

| Folder | Permission |
|---|---|
| `storage/` | **755** (recursive) |
| `bootstrap/cache/` | **755** |

Jika masih error 500, coba **775** untuk `storage/` dan subfoldernya.

---

## G. SSL (HTTPS)

cPanel → **SSL/TLS Status** atau **Let's Encrypt™**

- Aktifkan SSL untuk **okelaundry.my.id** dan **www.okelaundry.my.id**
- Pastikan `.env`: `APP_URL=https://okelaundry.my.id`
- Setelah ganti `.env`: `php artisan config:cache`

---

## H. Cron Job (backup otomatis)

cPanel → **Cron Jobs** → **Add New Cron Job**

| Setting | Nilai |
|---|---|
| Minute | `*` |
| Hour | `*` |
| Day | `*` |
| Month | `*` |
| Weekday | `*` |

**Command** (sesuaikan path):

```bash
/usr/local/bin/php /home/username/okelaundry.my.id/artisan schedule:run >> /dev/null 2>&1
```

> Path PHP: cPanel → **MultiPHP INI Editor** atau jalankan `which php` di Terminal.

Backup database otomatis jalan setiap hari **02:00**.

---

## I. Cek setelah live

| Cek | URL / aksi |
|---|---|
| Health check | https://okelaundry.my.id/up |
| Halaman pelanggan | https://okelaundry.my.id |
| Login admin | https://okelaundry.my.id/login |
| Ganti password admin | Tab Profil Admin |
| Upload banner/logo | Tab Pengaturan |

---

## Troubleshooting cPanel

### Error 500 — artisan OK di Terminal, tapi website & test.php 500

Gejala: `php artisan about` sukses, migration OK, tapi browser menampilkan halaman hitam **500 Internal Server Error** (bahkan `test.php` dengan `echo "WEB OK"`).

**Penyebab umum:** Semua file Laravel ada **di dalam** `public_html` + rewrite `.htaccess` ke subfolder `public/` tidak stabil di LiteSpeed/cPanel, **atau** user web tidak bisa membaca file (permission).

**Solusi — pisahkan Laravel dari web root (disarankan):**

Struktur target:

```
/home/fhbxfpvv/
├── okelaundry/          ← app, vendor, storage, .env, artisan
└── public_html/         ← index.php, .htaccess, build/, storage (symlink)
```

Jalankan di **Terminal cPanel**:

```bash
cd ~/public_html
bash deploy/cpanel-split-public_html.sh
```

(SCRIPT ada di repo: `deploy/cpanel-split-public_html.sh` — upload ulang jika folder `deploy/` belum ada.)

**Atau manual singkat:**

```bash
cd ~
mkdir -p okelaundry
cd public_html
mv app bootstrap config database deploy resources routes storage vendor artisan composer.json composer.lock .env ../okelaundry/
cp -a public/.htaccess .htaccess
cp -a public/build .
rm -rf public
# Salin deploy/index.public_html.php → public_html/index.php
ln -sfn ~/okelaundry/storage/app/public ~/public_html/storage
echo '<?php echo "WEB OK";' > test.php
chmod 711 ~
find ../okelaundry -type d -exec chmod 755 {} \;
chmod -R ug+rwx ../okelaundry/storage ../okelaundry/bootstrap/cache
cd ../okelaundry && php artisan config:cache
```

**Tes berurutan:**

1. `https://okelaundry.my.id/test.php` → harus tampil `WEB OK`
2. `https://okelaundry.my.id/up` → health check Laravel
3. `https://okelaundry.my.id` → homepage

Jika `test.php` masih 500, rename `.htaccess` → `.htaccess.off` lalu refresh — jika baru OK, masalah di rewrite (hubungi host atau pakai struktur split di atas).

**Setelah live:** hapus `test.php`, pastikan `APP_DEBUG=false`, ganti password admin.

---

Penyebab: isi folder **`public/`** saja yang ada di `public_html`, sementara folder **`vendor/`** (dan `app/`, `bootstrap/`, dll.) tidak ada di folder **induk**-nya.

`public_html/index.php` memanggil `../vendor/autoload.php` → artinya harus ada:

```
/home/fhbxfpvv/vendor/autoload.php   ← wajib ada
/home/fhbxfpvv/public_html/index.php
```

**Solusi A — Ubah document root (paling rapi)**

1. Extract `okelaundry-cpanel.zip` ke **`/home/fhbxfpvv/okelaundry/`** (bukan ke dalam `public_html`)
2. Pastikan ada `/home/fhbxfpvv/okelaundry/vendor/autoload.php`
3. cPanel → **Domains** → **okelaundry.my.id** → Document Root:
   ```
   /home/fhbxfpvv/okelaundry/public
   ```
   (sesuaikan username; contoh: `/home/fhbxfpvv/okelaundry/public`)
4. Kosongkan atau abaikan isi lama `public_html` jika document root sudah pindah

**Solusi B — Tetap pakai `public_html` sebagai web root**

Struktur wajib:

```
/home/fhbxfpvv/
├── app/
├── bootstrap/
├── config/
├── database/
├── deploy/
├── resources/
├── routes/
├── storage/
├── vendor/          ← upload / extract ke sini
├── artisan
├── composer.json
├── .env
└── public_html/     ← HANYA isi folder public/ Laravel
    ├── index.php
    ├── .htaccess
    └── build/
```

Langkah:
1. File Manager → keluar dari `public_html`
2. Upload/extract `app`, `bootstrap`, `vendor`, `storage`, dll. ke **`/home/fhbxfpvv/`** ( satu level di atas `public_html`)
3. Isi `public_html` **hanya** file dari folder `public/` (index.php, .htaccess, build/, favicon, dll.)
4. Cek: `/home/fhbxfpvv/vendor/autoload.php` harus ada

**Solusi C — `vendor/` belum ter-upload**

Jika struktur sudah benar tapi `vendor/` kosong:
- Terminal cPanel: `cd ~/okelaundry && composer install --no-dev --optimize-autoloader`
- Atau upload ulang folder `vendor/` dari ZIP (±25 MB)

---

### Error: PHP `ea-php74` / versi PHP salah

Log menunjukkan **PHP 7.4**. Laravel OKE Laundry butuh **PHP 8.3+**.

1. cPanel → **MultiPHP Manager**
2. Pilih domain **okelaundry.my.id** → **PHP 8.3** (atau 8.2 minimum)
3. **Select PHP Version** → centang: `pdo_mysql`, `mbstring`, `openssl`, `fileinfo`, `gd`, `curl`, `zip`, `tokenizer`, `xml`

---

| Gejala | Solusi |
|---|---|
| **500 Internal Server Error** | Baca `storage/logs/laravel.log` via File Manager; cek permission `storage/` |
| **403 Forbidden** | Document root salah; harus ke `public/` |
| **419 Page Expired** (login) | `APP_URL` harus HTTPS; `php artisan config:clear`; hard refresh browser |
| **CSS/JS tidak load** | Pastikan `public/build/` ter-upload |
| **Logo/banner 404** | `php artisan storage:link`; cek permission `storage/app/public` |
| **composer: command not found** | Upload folder `vendor/` dari lokal, atau minta host aktifkan Composer |
| **Class not found** | Jalankan `composer dump-autoload` |

---

## Checklist cepat

- [ ] `npm run build` di lokal
- [ ] Upload project (+ `vendor/` atau `composer install`)
- [ ] Document root → `public/`
- [ ] Database + user MySQL dibuat
- [ ] File `.env` + `php artisan key:generate`
- [ ] PHP 8.3 + extension aktif
- [ ] `storage:link`, `migrate`, `config:cache`
- [ ] SSL aktif
- [ ] Cron scheduler
- [ ] Ganti password admin
