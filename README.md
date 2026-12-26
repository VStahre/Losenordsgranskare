# Lösenordsgranskare

Ett litet Bash-skript som granskar hur starkt ett lösenord är.
Det kontrollerar längd och teckentyper (små/stora bokstäver, siffror,
specialtecken) och ger ett omdöme i terminalen.

## Miljökrav
- Bash 5+
- Kali Linux (eller annan Linux-miljö)

## Installation
    git clone https://github.com/VStahre/Losenordsgranskare.git
    cd Losenordsgranskare
    chmod +x granskare.sh

## Användning
    ./granskare.sh 'DittLosenord123!'

Skriptet skriver ut ett omdöme baserat på längd och teckentyper.

## Integritet (GDPR)
Använd bara påhittade testlösenord. Riktiga lösenord sparas aldrig i filer.
