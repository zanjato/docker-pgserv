#!/bin/bash

set -eu

while true; do
  read user comm < <(ps -o user= -o comm= -p 1)
  if [[ "${user}" == 'postgres' && "${comm}" == 'postgres' ]]; then
    break
  fi
  sleep 3
done

while ! pg_isready -q -U postgres; do
 : # Ожидать готовности PostgreSQL
done

chown -R postgres:postgres "${PGDATA}"
find "${PGDATA}" -type d -exec chmod go=rwx {} \;
find "${PGDATA}" -type f -exec chmod go=rw {} \;
