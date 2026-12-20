#!/usr/bin/env bash
# Upload the files under site/ to the Azure Storage static website container.
#
# Requires AZURE_SAS_URL: a container SAS URL with write (and list) permission.
# It may point at the account root (https://<account>.blob.core.windows.net/?<sas>),
# in which case the static website container $web is used, or at a container.
#
# Only uploads; never deletes. Product folders published by other projects
# (e.g. observatoryrc/) are left untouched.
set -euo pipefail

: "${AZURE_SAS_URL:?AZURE_SAS_URL is not set}"

SITE_DIR="${SITE_DIR:-$(cd "$(dirname "$0")/.." && pwd)/site}"
CACHE_CONTROL="${CACHE_CONTROL:-public, max-age=300}"

base="${AZURE_SAS_URL%%\?*}"
sas="${AZURE_SAS_URL#*\?}"
base="${base%/}"
# Account root given: use the static website container.
if [[ "$base" =~ ^https://[^/]+$ ]]; then
  base="$base/%24web"
fi

content_type() {
  case "$1" in
    *.html) echo "text/html; charset=utf-8" ;;
    *.css)  echo "text/css; charset=utf-8" ;;
    *.js)   echo "text/javascript; charset=utf-8" ;;
    *.svg)  echo "image/svg+xml" ;;
    *.png)  echo "image/png" ;;
    *.jpg|*.jpeg) echo "image/jpeg" ;;
    *.webp) echo "image/webp" ;;
    *.ico)  echo "image/x-icon" ;;
    *.json) echo "application/json" ;;
    *.txt)  echo "text/plain; charset=utf-8" ;;
    *.xml)  echo "application/xml" ;;
    *) echo "application/octet-stream" ;;
  esac
}

# Preflight: the SAS must reach the container.
code=$(curl -sS -o /dev/null -w '%{http_code}' "$base?$sas&restype=container&comp=list&maxresults=1")
if [[ "$code" != "200" ]]; then
  echo "Preflight failed: listing the container returned HTTP $code" >&2
  exit 1
fi

cd "$SITE_DIR"
count=0
while IFS= read -r -d '' file; do
  rel="${file#./}"
  code=$(curl -sS -o /dev/null -w '%{http_code}' -X PUT \
    -H "x-ms-blob-type: BlockBlob" \
    -H "x-ms-blob-content-type: $(content_type "$rel")" \
    -H "x-ms-blob-cache-control: $CACHE_CONTROL" \
    --data-binary "@$file" \
    "$base/$rel?$sas")
  if [[ "$code" != "201" ]]; then
    echo "Upload failed for $rel: HTTP $code" >&2
    exit 1
  fi
  echo "uploaded $rel"
  count=$((count + 1))
done < <(find . -type f -print0 | sort -z)

echo "Published $count file(s)."
