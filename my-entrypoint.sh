#!/bin/bash

set -eu

if [[ "${POSTGRES_PASSWORD_FILE:-}" ]]; then
  cp /tmp/pg_su_passwd "${POSTGRES_PASSWORD_FILE}"
  chown postgres:postgres "${POSTGRES_PASSWORD_FILE}"
  chmod 600 "${POSTGRES_PASSWORD_FILE}"
fi

(set -m; relax-dbs-perms.sh &)

exec docker-entrypoint.sh "$@"
