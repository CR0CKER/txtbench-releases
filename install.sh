#!/usr/bin/env bash
# Install txtbench for the current user (no root), or update it:
#
#   curl -fsSL https://raw.githubusercontent.com/CR0CKER/txtbench-releases/main/install.sh | bash
#
# With `| bash -s -- --uninstall` it removes txtbench again; drafts stay.
# TXTBENCH_VERSION=0.2.0 installs that version instead of the newest.
# Downloads the release for this system, checks it against the release's
# checksum, and runs the installer inside. Everything goes to ~/.local.
set -euo pipefail

# In a function, so a download of this script that breaks off runs nothing.
main() {
  local releases=${TXTBENCH_RELEASES:-https://github.com/CR0CKER/txtbench-releases/releases}
  local version=${TXTBENCH_VERSION-} from arch entry name sum
  [[ $(uname) == Linux ]] || stop "txtbench is only out for Linux so far."
  arch=$(uname -m)
  [[ $arch == x86_64 || $arch == aarch64 ]] || stop "there is no txtbench for $arch."
  for tool in curl tar gzip sha256sum; do
    command -v "$tool" >/dev/null || stop "$tool is needed; install it first."
  done

  if [[ -n $version ]]; then
    [[ $version =~ ^[0-9A-Za-z.-]+$ ]] || stop "\"$version\" is not a version."
    from="$releases/download/v$version"
  else
    from="$releases/latest/download"
  fi
  # Not local: the trap runs after main has returned.
  tmp=$(mktemp -d)
  trap 'rm -rf -- "$tmp"' EXIT
  curl -fsSL "$from/latest.json" -o "$tmp/latest.json" || stop "no release found at $from"
  entry=$(tr -d '\n' <"$tmp/latest.json" | grep -o "\"linux-$arch\": *{[^}]*}") || stop "this release has no download for $arch."
  name=$(sed -n 's/.*"name": *"\([0-9A-Za-z._-]*\)".*/\1/p' <<<"$entry")
  sum=$(sed -n 's/.*"sha256": *"\([0-9a-f]\{64\}\)".*/\1/p' <<<"$entry")
  [[ -n $name && -n $sum ]] || stop "the release information can't be read."

  echo "Downloading $name"
  curl -fL --progress-bar "$from/$name" -o "$tmp/$name"
  (cd "$tmp" && echo "$sum  $name" | sha256sum -c --quiet -) || stop "the download is damaged; try again."
  mkdir "$tmp/new"
  tar -xzf "$tmp/$name" -C "$tmp/new"
  bash "$tmp"/new/*/scripts/install.sh --no-build "$@" </dev/null
}

stop() {
  echo "error: $*" >&2
  exit 1
}

main "$@"
