#!/usr/bin/env bash
set -e

cd -- "$(dirname -- "${BASH_SOURCE[0]}")"

if ! npm_user=$(npm whoami); then
  printf 'Could not verify npm login. If your session expired, run npm login --auth-type=web and try again.\n' >&2
  exit 1
fi

printf 'Publishing as %s\n' "$npm_user"
exec npm publish
