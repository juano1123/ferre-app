#!/usr/bin/env bash
set -euo pipefail

npm install -g @nestjs/cli

install_gitleaks() {
  local version="8.30.1"
  local arch
  arch="$(dpkg --print-architecture)"
  case "$arch" in
    amd64) arch="x64" ;;
    arm64) arch="arm64" ;;
    *)
      echo "gitleaks: unsupported architecture '$arch', skipping install" >&2
      return 0
      ;;
  esac

  local tmp_dir
  tmp_dir="$(mktemp -d)"
  trap 'rm -rf "$tmp_dir"' RETURN

  local tarball="gitleaks_${version}_linux_${arch}.tar.gz"
  local base_url="https://github.com/gitleaks/gitleaks/releases/download/v${version}"

  curl -sSfL "${base_url}/${tarball}" -o "${tmp_dir}/${tarball}"
  curl -sSfL "${base_url}/gitleaks_${version}_checksums.txt" -o "${tmp_dir}/checksums.txt"
  (cd "$tmp_dir" && grep " ${tarball}\$" checksums.txt | sha256sum -c -)

  tar -xzf "${tmp_dir}/${tarball}" -C "${tmp_dir}" gitleaks
  install -m 755 "${tmp_dir}/gitleaks" /usr/local/bin/gitleaks
}

install_gitleaks || echo "gitleaks: install failed — the security agent will note it as not installed" >&2
