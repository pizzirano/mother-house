#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."

if [ -n "${CODESPACE_NAME:-}" ]; then
  COMPUTED_DOMAIN="${CODESPACE_NAME}-80.${GITHUB_CODESPACES_PORT_FORWARDING_DOMAIN}"
else
  COMPUTED_DOMAIN="localhost"
fi

if ! grep -q '^SECRET_KEY=.\+' .env; then
  NEW_SECRET=$(openssl rand -hex 32)
  sed -i "s/^SECRET_KEY=.*/SECRET_KEY=${NEW_SECRET}/" .env
  echo "🔑 SECRET_KEY gerada e salva em .env"
fi

sed -i "s/^DOMAIN=.*/DOMAIN=${COMPUTED_DOMAIN}/" .env

echo "🌐 DOMAIN definido como: ${COMPUTED_DOMAIN}"
echo "🚀 Subindo a stack enxuta do WorkAdventure..."
docker compose up -d

echo ""
echo "Pronto. Acesse em: https://${COMPUTED_DOMAIN}/"
echo "Confira na aba 'Ports' do VS Code que a porta 80 está como 'Public'."
