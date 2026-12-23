#!/usr/bin/env sh
trap 'exit 0' PIPE
changed="$(sed -n 's|^+++ b/||p')"
fonts="$(printf '%s\n' "$changed" | grep -c '\.woff2$' || true)"
confs="$(printf '%s\n' "$changed" | grep -c '\.conf$' || true)"
nginx -t >/dev/null 2>&1 && ok=1 || ok=0
printf 'fonts=%d confs=%d nginx_ok=%d\n' "$fonts" "$confs" "$ok"