#!/bin/bash
# granskare.sh - Granskar hur starkt ett lösenord är
# Användning: ./granskare.sh 'DittLösenord123!'

if [ "$1" = "--help" ] || [ "$1" = "-h" ]; then
    echo "Lösenordsgranskare - kollar hur starkt ett lösenord är"
    echo ""
    echo "Användning:"
    echo "  ./granskare.sh 'ditt lösenord'"
    echo ""
    echo "Kontrollerar: längd, teckentyper och om lösenordet finns i rockyou.txt"
    echo ""
    echo "Flaggor:"
    echo "  -h, --help    Visa denna hjälp"
    echo "  -v, --version Visa version"
    exit 0
fi

if [ "$1" = "--version" ] || [ "$1" = "-v" ]; then
    echo "granskare.sh 1.0.0"
    exit 0
fi

if [[ "$1" == --* ]]; then
    echo "Fel: Okänd flagga: $1"
    echo "Se vilka flaggor som finns: ./granskare.sh --help"
    exit 1
fi

LOSENORD="$1"

if [ -z "$LOSENORD" ]; then
    echo "Användning: ./granskare.sh 'DittLösenord'"
    exit 1
fi

if [ -n "$2" ]; then
    echo "Fel: Flera ord upptäckta. Sätt lösenordet inom citattecken:"
    echo "  ./granskare.sh 'ditt lösenord'"
    exit 1
fi

LANGD=${#LOSENORD}
POANG=0

if [[ "$LOSENORD" =~ [a-z] ]]; then POANG=$((POANG + 1)); fi
if [[ "$LOSENORD" =~ [A-Z] ]]; then POANG=$((POANG + 1)); fi
if [[ "$LOSENORD" =~ [0-9] ]]; then POANG=$((POANG + 1)); fi
if [[ "$LOSENORD" =~ [^a-zA-Z0-9] ]]; then POANG=$((POANG + 1)); fi

LACKT=0
ROCKYOU_FINNS=1
ROCKYOU="/usr/share/wordlists/rockyou.txt"
if [ -f "$ROCKYOU" ]; then
    if grep -qxF -- "$LOSENORD" "$ROCKYOU"; then LACKT=1; fi
elif [ -f "$ROCKYOU.gz" ]; then
    if zgrep -qxF -- "$LOSENORD" "$ROCKYOU.gz"; then LACKT=1; fi
else
    ROCKYOU_FINNS=0
fi

echo "=== Lösenordsgranskare ==="
echo "Längd: $LANGD tecken"
echo "Teckentyper: $POANG av 4"

if [ "$ROCKYOU_FINNS" -eq 0 ]; then
    echo "OBS: rockyou.txt hittades inte - läckkontrollen hoppades över."
fi

if [ "$LACKT" -eq 1 ]; then
    echo "Omdöme: SVAGT - lösenordet finns i rockyou.txt (läckt)!"
elif [ "$LANGD" -ge 12 ] && [ "$POANG" -eq 4 ]; then
    echo "Omdöme: STARKT"
elif [ "$LANGD" -ge 8 ] && [ "$POANG" -ge 3 ]; then
    echo "Omdöme: OKEJ"
else
    echo "Omdöme: SVAGT"
fi
