#!/usr/bin/env bash
# Run semantic-release. Used for real releases and for the trial on pull requests,
# so both use the same versions. Renovate updates them here.
set -euo pipefail

exec npx --yes \
  -p semantic-release@26.0.3 \
  -p @semantic-release/exec@8.0.1 \
  -p conventional-changelog-conventionalcommits@10.4.3 \
  semantic-release "$@"
