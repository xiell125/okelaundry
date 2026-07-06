#!/bin/bash
# Perbaikan 500 di cPanel: pisahkan Laravel (okelaundry/) dari web root (public_html/)
# Jalankan di Terminal cPanel sebagai user hosting (contoh: fhbxfpvv)
#
# Struktur akhir:
#   /home/USER/okelaundry/     → app, vendor, storage, .env, artisan
#   /home/USER/public_html/    → index.php, .htaccess, build/, storage (symlink)

set -e

USER_HOME="${HOME:-/home/fhbxfpvv}"
WEB_ROOT="$USER_HOME/public_html"
LARAVEL_ROOT="$USER_HOME/okelaundry"

echo "==> Home: $USER_HOME"
echo "==> Web root: $WEB_ROOT"
echo "==> Laravel: $LARAVEL_ROOT"

mkdir -p "$LARAVEL_ROOT"

cd "$WEB_ROOT"

# Pindahkan folder Laravel ke okelaundry/ (abaikan jika sudah dipindah)
for dir in app bootstrap config database deploy resources routes storage vendor; do
  if [ -d "$dir" ]; then
    echo "==> Pindah $dir -> okelaundry/"
    mv "$dir" "$LARAVEL_ROOT/"
  fi
done

for file in artisan composer.json composer.lock .env; do
  if [ -f "$file" ]; then
    echo "==> Pindah $file -> okelaundry/"
    mv "$file" "$LARAVEL_ROOT/"
  fi
done

# Salin asset & htaccess dari public/ ke public_html (jika masih ada subfolder public/)
if [ -d public ]; then
  echo "==> Salin isi public/ ke public_html/"
  cp -a public/.htaccess "$WEB_ROOT/.htaccess"
  [ -d public/build ] && cp -a public/build "$WEB_ROOT/"
  [ -f public/favicon.ico ] && cp -a public/favicon.ico "$WEB_ROOT/" || true
  [ -f public/robots.txt ] && cp -a public/robots.txt "$WEB_ROOT/" || true
  rm -rf public
fi

# index.php untuk public_html (path ke ../okelaundry)
cat > "$WEB_ROOT/index.php" << 'PHP'
<?php

use Illuminate\Foundation\Application;
use Illuminate\Http\Request;

define('LARAVEL_START', microtime(true));

$laravelRoot = dirname(__DIR__).'/okelaundry';

if (file_exists($maintenance = $laravelRoot.'/storage/framework/maintenance.php')) {
    require $maintenance;
}

require $laravelRoot.'/vendor/autoload.php';

/** @var Application $app */
$app = require_once $laravelRoot.'/bootstrap/app.php';

$app->usePublicPath(__DIR__);

$app->handleRequest(Request::capture());
PHP

# .htaccess Laravel standard di public_html (front controller index.php)
cat > "$WEB_ROOT/.htaccess" << 'HTACCESS'
<IfModule mod_rewrite.c>
    <IfModule mod_negotiation.c>
        Options -MultiViews -Indexes
    </IfModule>

    RewriteEngine On

    RewriteCond %{HTTP:Authorization} .
    RewriteRule .* - [E=HTTP_AUTHORIZATION:%{HTTP:Authorization}]

    RewriteCond %{HTTP:x-xsrf-token} .
    RewriteRule .* - [E=HTTP_X_XSRF-Token:%{HTTP:X-XSRF-Token}]

    RewriteCond %{REQUEST_FILENAME} !-d
    RewriteCond %{REQUEST_URI} (.+)/$
    RewriteRule ^ %1 [L,R=301]

    RewriteCond %{REQUEST_FILENAME} !-d
    RewriteCond %{REQUEST_FILENAME} !-f
    RewriteRule ^ index.php [L]
</IfModule>
HTACCESS

# Lindungi folder Laravel (di luar public_html)
if [ ! -f "$LARAVEL_ROOT/.htaccess" ]; then
  cat > "$LARAVEL_ROOT/.htaccess" << 'DENY'
<IfModule mod_authz_core.c>
    Require all denied
</IfModule>
<IfModule !mod_authz_core.c>
    Deny from all
</IfModule>
DENY
fi

# Permission
echo "==> Atur permission"
find "$LARAVEL_ROOT" -type d -exec chmod 755 {} \;
find "$LARAVEL_ROOT" -type f -exec chmod 644 {} \;
chmod -R ug+rwx "$LARAVEL_ROOT/storage" "$LARAVEL_ROOT/bootstrap/cache"
chmod 711 "$USER_HOME" 2>/dev/null || true
chmod 755 "$WEB_ROOT"
chmod 644 "$WEB_ROOT/index.php" "$WEB_ROOT/.htaccess"

# Symlink upload: public_html/storage -> okelaundry/storage/app/public
echo "==> Symlink storage untuk URL /storage/"
rm -f "$WEB_ROOT/storage"
ln -sfn "$LARAVEL_ROOT/storage/app/public" "$WEB_ROOT/storage"

# Tes PHP web (bypass Laravel)
echo '<?php echo "WEB OK ".PHP_VERSION;' > "$WEB_ROOT/test.php"
chmod 644 "$WEB_ROOT/test.php"

# Artisan dari folder Laravel
cd "$LARAVEL_ROOT"
php artisan config:clear
php artisan route:clear
php artisan view:clear
php artisan storage:link 2>/dev/null || true
php artisan config:cache

echo ""
echo "Selesai. Tes:"
echo "  1. https://okelaundry.my.id/test.php  (harus: WEB OK 8.x)"
echo "  2. https://okelaundry.my.id/up          (harus: OK health)"
echo "  3. https://okelaundry.my.id             (homepage)"
echo ""
echo "Jika test.php masih 500: rename .htaccess -> .htaccess.off lalu refresh test.php"
echo "Hapus test.php setelah sukses."
