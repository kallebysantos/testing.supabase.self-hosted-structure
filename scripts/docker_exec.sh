#!/usr/bin/env bash

set -e

SCRIPT=$(readlink -f "$0")
SCRIPTPATH=$(dirname "$SCRIPT")

export $(grep -v '^#' "$SCRIPTPATH/../.env" | xargs)

docker compose -p "my-supabase-project" --project-directory . --env-file=./.env \
  -f ./prod/supabase/docker-compose.yml -f ./prod/supabase/docker-compose.s3.yml "--env-file=./prod/supabase/.env" \
  $@
