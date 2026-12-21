#!/bin/bash
# granskare.sh - Granskar hur starkt ett losenord ar
# Anvandning: ./granskare.sh "DittLosenord123!"

LOSENORD="$1"

# Avbryt om inget losenord gavs
if [ -z "$LOSENORD" ]; then
    echo "Anvandning: ./granskare.sh \"DittLosenord\""
    exit 1
fi

LANGD=${#LOSENORD}
POANG=0

# Kolla teckentyper
if [[ "$LOSENORD" =~ [a-z] ]]; then POANG=$((POANG + 1)); fi
if [[ "$LOSENORD" =~ [A-Z] ]]; then POANG=$((POANG + 1)); fi
if [[ "$LOSENORD" =~ [0-9] ]]; then POANG=$((POANG + 1)); fi
if [[ "$LOSENORD" =~ [^a-zA-Z0-9] ]]; then POANG=$((POANG + 1)); fi

echo "=== Losenordsgranskare ==="
echo "Langd: $LANGD tecken"
echo "Teckentyper: $POANG av 4"

# Omdome
if [ "$LANGD" -ge 12 ] && [ "$POANG" -eq 4 ]; then
    echo "Omdome: STARKT"
elif [ "$LANGD" -ge 8 ] && [ "$POANG" -ge 3 ]; then
    echo "Omdome: OKEJ"
else
    echo "Omdome: SVAGT"
fi
