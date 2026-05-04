#!/bin/sh
set -e

cat > /var/www/html/.env <<EOF
CI_ENVIRONMENT = production

app.baseURL = ${APP_BASE_URL}

PURCHASE_CODE = ${PURCHASE_CODE}
LICENSE_KEY = ${LICENSE_KEY}

APP_ID = ${APP_ID}
APP_KEY = ${APP_KEY}

cookie.prefix = 'vr_'

database.default.hostname = ${DB_HOST}
database.default.database = ${DB_DATABASE}
database.default.username = ${DB_USERNAME}
database.default.password = ${DB_PASSWORD}
database.default.DBDriver = MySQLi
database.default.port = 3306
EOF

exec apache2-foreground