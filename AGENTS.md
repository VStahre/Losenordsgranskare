# AGENTS.md

Regler för AI-agenter som arbetar i det här repot.

## Om projektet
granskare.sh är ett Bash-script som bedömer hur starkt ett lösenord är.

## Kodregler
- Skriv enkel Bash som en nybörjare kan förstå.
- Skriv meddelanden till användaren på svenska.
- Använd exit 0 när det går bra och exit 1 vid fel.

## Arbetssätt
- Ändra aldrig direkt i main. Skapa en branch och en Pull Request.
- Lös en sak per Pull Request.
- En människa ska granska och godkänna innan något mergas.
- Skriv i varje Pull Request: syfte, vem som skapat den, hur AI har använts och vilka tester som körts.

## Tester före Pull Request
- Kör `shellcheck granskare.sh`. Den ska inte ge några varningar.
- Testa ett starkt, ett okej, ett svagt och ett tomt lösenord.
- Testa `--help` och `--version`.

## Säkerhet
- Använd bara påhittade testlösenord.
- Spara eller skicka aldrig lösenord någonstans.
- Lägg aldrig in tokens eller andra hemligheter i repot.
