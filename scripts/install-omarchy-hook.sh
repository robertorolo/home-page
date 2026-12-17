#!/bin/bash
# Install the Omarchy theme-set hook that keeps theme.css in sync with the
# active Omarchy theme, then generate theme.css for the current theme.
# Re-run this if the repository moves to a different path.

set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SYNC="$ROOT/scripts/omarchy-theme-sync.sh"

if ! command -v omarchy >/dev/null 2>&1; then
  echo "install-omarchy-hook: omarchy command not found" >&2
  exit 1
fi

chmod +x "$SYNC"

tmpdir="$(mktemp -d)"
trap 'rm -rf "$tmpdir"' EXIT
hook="$tmpdir/home-page-theme-sync"
printf '#!/bin/bash\nexec %q "$@"\n' "$SYNC" > "$hook"
chmod +x "$hook"

omarchy hook install theme-set "$hook"
"$SYNC" "$@"
