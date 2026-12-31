#!/usr/bin/env bash
# Release the checked-out commit to a throwaway local repository, to check that the
# release tooling works. Nothing is published: the GitHub plugin is left out.
set -euo pipefail

trial=$(mktemp -d)
trap 'rm -rf "$trial"' EXIT

git clone --quiet --bare . "$trial/remote.git"
git -C "$trial/remote.git" update-ref refs/heads/main "$(git rev-parse HEAD)"
git clone --quiet --branch main "$trial/remote.git" "$trial/work"
cd "$trial/work"

jq 'del(.plugins[] | select(.[0]? == "@semantic-release/github"))' .releaserc.json > "$trial/releaserc"
mv "$trial/releaserc" .releaserc.json
git -c user.name=trial -c user.email=trial@localhost -c commit.gpgsign=false \
  commit --quiet --all --message "fix: trial release"
git push --quiet origin main

# Without GITHUB_ACTIONS semantic-release looks at this clone's branch, not at the
# pull request.
env -u GITHUB_ACTIONS -u GITHUB_TOKEN -u GH_TOKEN \
  scripts/release.sh --no-ci --repository-url "file://$trial/remote.git"

tag=$(git tag --points-at HEAD)
version=$(python3 -c 'import json, zipfile
print(json.loads(zipfile.ZipFile("dist/quinled_updater.zip").read("manifest.json"))["version"])')
if [[ -z $tag || $tag != "v$version" ]]; then
  echo "::error::Expected a tag matching the version in the zip, got tag '$tag' and version '$version'."
  exit 1
fi
echo "Trial release $tag works."
