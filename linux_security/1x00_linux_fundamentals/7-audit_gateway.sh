#!/bin/bash

set -e

AUDITOR="$1"
WRAPPER="/usr/local/bin/audit-read-secret"
SUDOERS="/etc/sudoers.d/audit-read-secret"

cat > "$WRAPPER" <<'EOF'
#!/bin/bash

if [ "$#" -ne 0 ]; then
    exit 1
fi

exec /usr/bin/cat -- /var/www/html/secret_config.php
EOF

chown root:root "$WRAPPER"
chmod 755 "$WRAPPER"

printf '%s ALL=(root) NOPASSWD: %s ""\n' "$AUDITOR" "$WRAPPER" > "$SUDOERS"

chown root:root "$SUDOERS"
chmod 440 "$SUDOERS"

visudo -cf "$SUDOERS" > /dev/null
