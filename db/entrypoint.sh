#!/bin/sh
set -e

mkdir -p "$PGDATA" /run/postgresql
chown postgres:postgres "$PGDATA" /run/postgresql
chmod 700 "$PGDATA"

if [ ! -s "$PGDATA/PG_VERSION" ]; then
  su-exec postgres initdb -D "$PGDATA" -U postgres --auth=trust --encoding=UTF8
  echo "host all all all trust" >> "$PGDATA/pg_hba.conf"

  # temporary local-only server to load the data
  su-exec postgres pg_ctl -D "$PGDATA" -o "-c listen_addresses=''" -w start
  su-exec postgres psql -v ON_ERROR_STOP=1 -U postgres -d postgres -f /words.sql
  su-exec postgres pg_ctl -D "$PGDATA" -m fast -w stop
fi

exec su-exec postgres postgres -D "$PGDATA" -c listen_addresses='*'