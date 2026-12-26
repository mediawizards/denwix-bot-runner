#!/usr/bin/env bash
# One bot run. Bot output is never printed: logs of a public repository are public.
set -uo pipefail
here="$PWD"; work="$(mktemp -d)"; trap 'rm -rf "$work"' EXIT
bash box.sh open app.enc "$work" && bash box.sh open state.enc "$work" || { echo "Could not open the bundle"; exit 1; }
cd "$work"
before=$(cat chats.json ad_state.json | sha256sum)
python main.py --once > last.log 2>&1; code=$?
# Even after a failure: what was already posted must be remembered.
if [ "$before" != "$(cat chats.json ad_state.json | sha256sum)" ]; then
  bash "$here/box.sh" seal "$here/state.enc" chats.json ad_state.json || code=1
fi
if [ $code -ne 0 ]; then bash "$here/box.sh" seal "$here/error.enc" last.log; fi
echo "Bot finished with exit code $code"
exit $code
