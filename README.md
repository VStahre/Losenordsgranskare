# Lösenordsgranskare

Ett litet Bash-skript som granskar hur starkt ett lösenord är, direkt i 
terminalen – utan att skicka lösenordet någonstans.

## Syfte och mål

Målet är snabb och begriplig återkoppling på ett lösenords styrka. Skriptet 
kontrollerar tre saker:

- **Längd** – antal tecken
- **Teckentyper** – små bokstäver, stora bokstäver, siffror och specialtecken
- **Läckage** – om lösenordet finns i den kända lösenordslistan rockyou.txt

Utifrån det ges ett omdöme: **STARKT**, **OKEJ** eller **SVAGT**.

## Flödesschema

```mermaid
flowchart TD
    A[Start] --> B{--help eller --version?}
    B -- Ja --> C[Skriv ut hjälp/version och avsluta med 0]
    B -- Nej --> Q{Okänd flagga?}
    Q -- Ja --> R[Felmeddelande och avsluta med 1]
    Q -- Nej --> D{Lösenord saknas?}
    D -- Ja --> E[Visa användning och avsluta med 1]
    D -- Nej --> F{Flera ord utan citattecken?}
    F -- Ja --> G[Felmeddelande och avsluta med 1]
    F -- Nej --> H[Räkna längd]
    H --> I[Räkna teckentyper, 0 till 4]
    I --> J{Finns i rockyou.txt?}
    J -- Ja --> K[Omdöme: SVAGT, läckt]
    J -- Nej --> L{Minst 12 tecken och alla 4 teckentyper?}
    L -- Ja --> M[Omdöme: STARKT]
    L -- Nej --> N{Minst 8 tecken och minst 3 teckentyper?}
    N -- Ja --> O[Omdöme: OKEJ]
    N -- Nej --> P[Omdöme: SVAGT]
```

## Systemkrav

- Bash 5+
- Linux-miljö (t.ex. Kali Linux)
- rockyou.txt för läck-kontrollen (finns i `/usr/share/wordlists/` på Kali).
  Saknas den hoppar skriptet över läck-kontrollen och visar en varning.

## Installation

    git clone https://github.com/VStahre/Losenordsgranskare.git
    cd Losenordsgranskare
    chmod +x granskare.sh

## Användning

    ./granskare.sh 'DittLösenord123!'

Sätt lösenordet inom enkla citattecken (`'...'`) i Kali/zsh, så funkar även tecken som `!`.

## Flaggor

| Flagga | Kort | Gör |
|--------|------|-----|
| `--help` | `-h` | Visar en kort hjälptext och avslutar |
| `--version` | `-v` | Visar scriptets version och avslutar |

Exempel:

    ./granskare.sh --help
    ./granskare.sh --version

## Skärmbild

<img width="397" height="114" alt="image" src="https://github.com/user-attachments/assets/7ecf9a61-834b-453d-86af-f9bda2ca6f3a" />


## Integritet (GDPR)

Använd bara påhittade testlösenord. Riktiga lösenord sparas aldrig i filer.
