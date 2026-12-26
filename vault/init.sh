#!/bin/sh
set -eu
umask 077
target=${1:?Vault-Pfad fehlt}
case "$target" in /*) ;; *) exit 2;; esac
cd "$target"
test -d .obsidian
if git rev-parse --is-inside-work-tree >/dev/null 2>&1; then echo "Privaten Vault außerhalb von Git wählen" >&2; exit 1; fi
set -C
for file in AGENTS MEMORY Entscheidungen "Haben Betrieb" Umsatzsteuer CLAUDE GEMINI; do
  test ! -e "$file.md" || continue
  case "$file" in
    AGENTS) note="Lies [[MEMORY]] und die aktuelle Periode. Zahlen in Haben prüfen. Quellen und offene Fragen dokumentieren. Keine Geheimnisse, Originalbelege oder Personenkennungen speichern. Keine Buchung oder Übermittlung ohne Freigabe. Aktualisiere die Übergabe nach jeder Sitzung." ;;
    MEMORY) note="Siehe [[AGENTS]], [[Entscheidungen]], [[Haben Betrieb]] und [[Umsatzsteuer]]. Je Sitzung Datum, Quelle, Ergebnis und nächsten Schritt ergänzen." ;;
    Entscheidungen) note="Datum · Periode · Entscheidung · Quelle · Folge für [[MEMORY]]" ;;
    "Haben Betrieb") note="Version · Zugriff · Sicherung · letzter Wiederherstellungstest · [[MEMORY]]" ;;
    Umsatzsteuer) note="Periode · Status · Abgleich · Protokollreferenz · [[Entscheidungen]]" ;;
    *) note="Lies AGENTS.md und MEMORY.md vor der Arbeit. Befolge die Regeln aus [[AGENTS]] und aktualisiere [[MEMORY]] nach der Sitzung." ;;
  esac
  printf '# %s\n\n%s\n' "$file" "$note" > "$file.md"
done
