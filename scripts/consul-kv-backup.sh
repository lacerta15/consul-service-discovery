#!/bin/bash
# Backup all Consul KV entries
CONSUL_ADDR="${CONSUL_ADDR:-http://localhost:8500}"
BACKUP_FILE="consul-kv-backup-$(date +%Y%m%d).json"

curl -s "${CONSUL_ADDR}/v1/kv/?recurse"     -H "X-Consul-Token: ${CONSUL_TOKEN:-}" > "$BACKUP_FILE"

echo "Consul KV backup saved to $BACKUP_FILE"
echo "Entries: $(jq 'length' "$BACKUP_FILE")"
