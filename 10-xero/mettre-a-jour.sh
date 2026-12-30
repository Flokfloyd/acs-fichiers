#!/bin/bash
# Demande le paquet des fiches, le contrôle, puis remplace fiches.dat et fiches.json. Au moindre doute, rien ne change.
set -euo pipefail
ici=$(cd "$(dirname "$0")" && pwd); t=$(mktemp -d)
code=$(curl -sS --max-time 120 -o "$t/r" -D "$t/h" -w "%{http_code}" -X POST "$URL/functions/v1/fiches-xero" -H "apikey: $ANON" -H "Authorization: Bearer $ANON")
if [ "$code" != 200 ]; then echo "Réponse $code"; head -c 300 "$t/r"; exit 1; fi
grep -i '^x-fiches:' "$t/h" | sed 's/^[^:]*: *//' | tr -d '\r' > "$t/i" || true
if [ ! -s "$t/i" ]; then grep -q '"ajour":true' "$t/r" && { echo "Aucune fiche modifiée."; exit 0; }; echo "Réponse inattendue"; exit 1; fi
python3 - "$t" "$ici" <<'P'
import json, sys, hashlib, shutil, os
t, ici = sys.argv[1:]
i = json.load(open(t + "/i")); b = open(t + "/r", "rb").read()
v = json.load(open(ici + "/fiches.json")) if os.path.exists(ici + "/fiches.json") else {}
assert hashlib.sha256(b).hexdigest() == i["sha256"] and len(b) == i["taille"], "paquet abîmé"
assert i["especes"] >= 0.9 * v.get("especes", 0) and i["genres"] >= 0.9 * v.get("genres", 0) and len(b) >= 0.8 * v.get("taille", 0), "trop de fiches manquantes : à vérifier à la main"
assert i["date"] > v.get("date", ""), "date"
shutil.copyfile(t + "/r", ici + "/fiches.dat"); json.dump(i, open(ici + "/fiches.json", "w"), indent=1)
print("Nouveau paquet :", i)
P
[ -n "${GITHUB_OUTPUT:-}" ] && echo "nouveau=oui" >> "$GITHUB_OUTPUT" || true
