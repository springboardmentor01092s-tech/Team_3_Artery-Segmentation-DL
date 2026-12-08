#!/usr/bin/env bash
set -euo pipefail

APP_ROOT="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"

python -m pip install --no-cache-dir -r "$APP_ROOT/backend/requirements.txt"

export PYTHONPATH="$APP_ROOT/backend:$APP_ROOT${PYTHONPATH:+:$PYTHONPATH}"

cd "$APP_ROOT/backend"

alembic upgrade head

exec uvicorn app.main:app --host 0.0.0.0 --port "${PORT:-8000}"
