bash
#!/bin/bash

set -e

echo "=================================="
echo "       INSTALADOR AGENDAPRO"
echo "=================================="

# Verificar dependências
for cmd in php composer node npm; do
    if ! command -v "$cmd" >/dev/null 2>&1; then
        echo "ERRO: $cmd não está instalado."
        exit 1
    fi
done

echo "[1/8] Instalando dependências PHP..."
composer install

echo "[2/8] Configurando ambiente..."
if [ ! -f .env ]; then
    cp .env.example .env
fi

echo "[3/8] Gerando chave da aplicação..."
if ! grep -q '^APP_KEY=base64:' .env; then
    php artisan key:generate
fi

echo "[4/8] Instalando dependências JavaScript..."
npm install

echo "[5/8] Compilando frontend..."
npm run build

echo "[6/8] Executando migrations..."
php artisan migrate --force

echo "[7/8] Cadastrando administrador..."
php artisan db:seed --class=AdminSeeder --force

echo "[8/8] Limpando caches..."
php artisan optimize:clear

echo "=================================="
echo " INSTALACAO CONCLUIDA COM SUCESSO!"
echo "=================================="

echo "Acesse: http://127.0.0.1:8000"
echo "Administrador: admin@admin.com"
echo "Senha: admin123"

echo "Para iniciar o servidor:"
echo "php artisan serve"
