#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
PLESK_HOST="${PLESK_HOST:-plesk}"
VHOST_ROOT="${VHOST_ROOT:-/var/www/vhosts/twinerd.com}"
HTTPDOCS_DIR="/var/www/vhosts/twinerd.com/pay.twinerd.com"
APP_LIB_DIR="/var/www/vhosts/twinerd.com/pay-twinerd-com-app/lib"
PRIVATE_DIR="/var/www/vhosts/twinerd.com/pay-twinerd-com-private"
RSYNC_OPTS=(-rlvz --no-owner --no-group --omit-dir-times --delete)

ssh -o BatchMode=yes "${PLESK_HOST}" "mkdir -p ${APP_LIB_DIR} ${HTTPDOCS_DIR} ${PRIVATE_DIR} && chmod 700 ${PRIVATE_DIR}"
rsync "${RSYNC_OPTS[@]}" "${ROOT_DIR}/app/lib/" "${PLESK_HOST}:${APP_LIB_DIR}/"
rsync "${RSYNC_OPTS[@]}" --exclude='.php-ini' --exclude='.php-version' --exclude='index.html' "${ROOT_DIR}/app/public/" "${PLESK_HOST}:${HTTPDOCS_DIR}/"

ssh -o BatchMode=yes "${PLESK_HOST}" "
  rm -f ${HTTPDOCS_DIR}/index.html
  PHP_BIN=/opt/plesk/php/8.3/bin/php
  for f in ${APP_LIB_DIR}/*.php ${HTTPDOCS_DIR}/*.php; do "\${PHP_BIN}" -l "\$f"; done
"
echo "Synced pay.twinerd.com to Plesk."
