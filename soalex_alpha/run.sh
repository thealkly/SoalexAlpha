#!/usr/bin/with-contenv bashio
# Manual entry point (e.g. `docker run ... /run.sh`).
# The canonical service launch lives in addon/rootfs/etc/services.d/soalex/run;
# this script stays aligned with it on purpose — same Python env, same flags.
set -euo pipefail

bashio::log.info "Starting Soalex backend (manual entry)..."

cd /opt/soalex

export SOALEX_DB_PATH="${SOALEX_DB_PATH:-/data/soalex.db}"
export SOALEX_PORT="${SOALEX_PORT:-8777}"
export PYTHONPATH="/opt/soalex/src:${PYTHONPATH:-}"

# --no-proxy-headers (A3): api/ingress_guard.py checks the real TCP peer. uvicorn
# reads X-Forwarded-For by DEFAULT and would let the caller choose that address,
# so dropping the flag is not enough — it must be switched off explicitly.
# --timeout-graceful-shutdown 1 (A1): open requests must not eat the time the
# lifespan teardown needs to bring the batteries to rest (soalex/common/teardown.py).
exec /opt/soalex/.venv/bin/uvicorn soalex.main:app \
    --host 0.0.0.0 \
    --port "${SOALEX_PORT}" \
    --no-proxy-headers \
    --timeout-graceful-shutdown 1
