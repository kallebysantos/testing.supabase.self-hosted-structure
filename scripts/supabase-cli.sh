#!/usr/bin/env bash

set -e

SCRIPT=$(readlink -f "$0")
SCRIPTPATH=$(dirname "$SCRIPT")

export $(grep -v '^#' "$SCRIPTPATH/../.env" | xargs)

PG_CONN_URL="postgresql://postgres:$POSTGRES_PASSWORD@$DEFAULT_HOST:$POSTGRES_PORT/$POSTGRES_DB"

ARGS=$*

# '--self-host' : Use Self host
if [[ $* == *"--self-host"* ]]; then
  ARGS="$@ --db-url $PG_CONN_URL"
fi

npx --yes supabase@$SUPABASE_CLI_VERSION --workdir ./src $(echo ${ARGS/--self-host/})
