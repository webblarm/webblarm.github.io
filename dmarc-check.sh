#!/bin/sh
# Reads MX, SPF and DMARC for one or more domains from public DNS.
# Usage: sh dmarc-check.sh example.se [example.com ...]
# Needs: dig. Sends nothing but DNS questions.
command -v dig >/dev/null || { echo "dig is missing (package: dnsutils or bind-utils)" >&2; exit 2; }
[ $# -gt 0 ] || { echo "usage: sh dmarc-check.sh domain [domain ...]" >&2; exit 2; }

txt() { dig +short +time=4 +tries=2 TXT "$1" | sed 's/" "//g; s/^"//; s/"$//'; }

for d in "$@"; do
  status=$(dig +time=4 +tries=2 MX "$d" | sed -n 's/.*status: \([A-Z]*\).*/\1/p')
  if [ "$status" != "NOERROR" ]; then
    echo "$d: could not be read (${status:-no answer})"
    continue
  fi
  mx=$(dig +short +time=4 +tries=2 MX "$d" | sort -n | head -1 | awk '{print $2}')
  spf=$(txt "$d" | grep -i '^v=spf1' || true)
  spfs=$(printf '%s' "$spf" | grep -c . || true)
  dmarc=$(txt "_dmarc.$d" | grep -i '^v=DMARC1' | head -1)
  p=$(printf '%s' "$dmarc" | tr 'A-Z' 'a-z' | tr -d ' ' | tr ';' '\n' | sed -n 's/^p=//p' | head -1)
  case "$p" in
    reject)     verdict="spoofed mail is blocked" ;;
    quarantine) verdict="spoofed mail goes to spam" ;;
    *)          if [ -z "$dmarc" ]; then verdict="no DMARC record, nothing is stopped"
                else verdict="the record only watches, nothing is stopped"; fi ;;
  esac
  echo "$d"
  echo "  MX:     ${mx:-none}"
  case "$spfs" in
    0) echo "  SPF:    none" ;;
    1) echo "  SPF:    $spf" ;;
    *) echo "  SPF:    $spfs records, only one is allowed" ;;
  esac
  echo "  DMARC:  ${dmarc:-none}"
  echo "  Result: $verdict"
done
