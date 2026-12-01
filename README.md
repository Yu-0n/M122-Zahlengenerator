# Zahlen-Reihengenerator

Der Zahlen-Reihengenerator ist ein PowerShell-Programm mit einem Menü. Darin wählt man eine Zahlenreihe aus und gibt an, wie viele Zahlen ausgegeben werden sollen.

Die Gruppen 1 bis 4 programmieren je **einen** Generator. Gruppe 5 programmiert den Launcher (`Launcher.ps1`), der alle Generatoren lädt und über das Menü aufruft. Die Gruppen arbeiten gleichzeitig. Damit am Schluss alles zusammenpasst, halten sich alle an dieselben Vorgaben.

## Projektstruktur

```
Zahlenreihengenerator/
├── Launcher.ps1              Gruppe 5
└── Generatoren/
    ├── Fibonacci.ps1         Gruppe 1
    ├── GeradeZahlen.ps1      Gruppe 2
    ├── Primzahlen.ps1        Gruppe 3
    └── Zweierpotenzen.ps1    Gruppe 4
```

## Gemeinsame Vorgaben für die Generatoren (Gruppen 1–4)

Diese Vorgaben sind die Schnittstelle zwischen den Generatoren und dem Launcher. Gruppe 5 verlässt sich darauf, also ändert sie nicht ohne Absprache.

1. Eure Datei liegt im Ordner `Generatoren` und hat **genau** den Namen aus der Projektstruktur oben.
2. Die Datei enthält **eine Funktion** mit dem vorgegebenen Namen. Ausserhalb der Funktion steht kein Code, denn dieser würde beim Laden durch den Launcher sofort ausgeführt.
3. Die Funktion hat genau einen Pflichtparameter `-anzahl` vom Typ `[int]`:

   ```powershell
   function Write-Beispiel {
       param(
           [Parameter(Mandatory)]
           [int]$anzahl
       )

       # eure Lösung
   }
   ```

4. Die Funktion gibt **genau so viele Zahlen** aus, wie im Parameter `anzahl` angegeben wurde, eine Zahl pro Zeile, mit `Write-Host`.
5. Die Eingabe prüft der Launcher (Gruppe 5). Ihr dürft davon ausgehen, dass `anzahl` eine ganze Zahl grösser als 0 ist.
6. Kommentiert die wichtigen Stellen in eurem Code und wählt sprechende Variablennamen.

### So testet ihr eure Funktion allein

```powershell
. .\Generatoren\EureDatei.ps1     # Funktion laden (Punkt + Leerzeichen am Anfang!)
Write-EureFunktion -anzahl 10     # Funktion aufrufen
```

Sobald Gruppe 5 einen ersten Launcher hat, testet ihr über `.\Launcher.ps1`, ob euer Generator auch im Menü funktioniert.

---

## Gruppe 1: Fibonacci-Folge

**Datei**: `Generatoren/Fibonacci.ps1`  
**Funktion**: `Write-Fibonacci`

### Auftrag
Gebt die ersten Zahlen der Fibonacci-Folge aus, exakt so viele wie im Parameter `anzahl` gefordert wurde. Die ersten beiden Zahlen sind 1 und 1. Jede weitere Zahl ist die Summe ihrer beiden Vorgänger.

### Beispiel
`Write-Fibonacci -anzahl 7`
```
1
1
2
3
5
8
13
```

### Hinweise
- Ihr braucht zwei Variablen für die beiden letzten Zahlen und eine Schleife.
- Prüft die Randfälle `-anzahl 1` (nur `1`) und `-anzahl 2` (`1`, `1`) besonders gut. Zählt nach, ob wirklich genau `anzahl` Zahlen erscheinen.

### Zusatzaufgabe
Ab welcher Anzahl wird das Ergebnis mit `[int]` falsch oder gibt einen Fehler? Findet heraus, warum, und behebt das Problem.

---

## Gruppe 2: Gerade Zahlen

**Datei**: `Generatoren/GeradeZahlen.ps1`  
**Funktion**: `Write-GeradeZahlen`

### Auftrag
Gebt die ersten geraden Zahlen aus, exakt so viele wie im Parameter `anzahl` gefordert wurde, beginnend bei 2.

### Beispiel
`Write-GeradeZahlen -anzahl 5`
```
2
4
6
8
10
```

### Hinweise
- Eine `for`-Schleife genügt.
- Es gibt mehrere Lösungswege: jeweils den Zähler verdoppeln, in Zweierschritten zählen oder mit dem Modulo-Operator `%` prüfen, ob eine Zahl gerade ist.

### Zusatzaufgabe
Setzt mindestens zwei dieser Lösungswege um und vergleicht sie. Welcher ist am einfachsten zu lesen, welcher braucht am wenigsten Schleifendurchläufe?

---

## Gruppe 3: Primzahlen

**Datei**: `Generatoren/Primzahlen.ps1`  
**Funktion**: `Write-Primzahlen`

### Auftrag
Gebt so viele Primzahlen aus, wie gemäss Parameter `anzahl` gefordert werden. Eine Primzahl ist eine natürliche Zahl grösser als 1, die nur durch 1 und sich selbst teilbar ist.

### Beispiel
`Write-Primzahlen -anzahl 6`
```
2
3
5
7
11
13
```

### Hinweise
- Ihr wisst im Voraus nicht, bis zu welcher Zahl ihr suchen müsst. Zählt deshalb, wie viele Primzahlen ihr schon gefunden habt, und sucht weiter, bis es `anzahl` sind (`while`-Schleife).
- Ob eine Zahl teilbar ist, prüft ihr mit dem Modulo-Operator: `$zahl % $teiler -eq 0`.
- Mit `break` könnt ihr die Prüfung abbrechen, sobald ihr einen Teiler gefunden habt.

### Zusatzaufgabe
Es genügt, Teiler bis zur Quadratwurzel der Zahl zu prüfen. Begründet, warum das stimmt, und baut die Optimierung ein. Messt mit `Measure-Command` den Unterschied bei `-anzahl 2000`.

---

## Gruppe 4: Zweierpotenzen

**Datei**: `Generatoren/Zweierpotenzen.ps1`  
**Funktion**: `Write-Zweierpotenzen`

### Auftrag
Gebt die ersten Zweierpotenzen aus, exakt so viele wie im Parameter `anzahl` gefordert wurde, beginnend bei 2¹ = 2.

### Beispiel
`Write-Zweierpotenzen -anzahl 6`
```
2
4
8
16
32
64
```

### Hinweise
- Jede Zahl ist das Doppelte der vorherigen. Ihr braucht dafür keine Potenzfunktion.
- Testet auch mit grossen Werten, z. B. `-anzahl 70`. Was passiert mit `[int]`, was mit `[long]`?

### Zusatzaufgabe
Sorgt dafür, dass auch sehr grosse Potenzen (z. B. 2¹⁰⁰) exakt ausgegeben werden (Tipp: `[bigint]`). Vergleicht euer Ergebnis mit `[math]::Pow(2, 100)` und erklärt den Unterschied.

---

## Gruppe 5 – Launcher

**Datei**: `Launcher.ps1` (im Hauptordner)  
**Aufgabe**: Menü, Eingabeprüfung, Aufruf der Generatoren

### Auftrag
Programmiert das Hauptprogramm. Es lädt die vier Generatoren, zeigt ein Menü an und ruft den gewählten Generator mit der eingegebenen Anzahl auf. Das Menü erscheint so lange immer wieder, bis man es mit `0` beendet.

### Beispiel
`.\Launcher.ps1`
```
===== Zahlenreihengenerator =====
1) Fibonacci
2) Gerade Zahlen
3) Primzahlen
4) Zweierpotenzen
0) Beenden
Auswahl: 3
Anzahl: 4
2
3
5
7
```

### Anforderungen
1. Die Generatoren werden per **Dot-Sourcing** aus dem Ordner `Generatoren` geladen. Verwendet dafür `$PSScriptRoot`, damit der Launcher auch funktioniert, wenn er aus einem anderen Ordner gestartet wird.
2. Die Funktionen ruft ihr genau so auf, wie es in den Gemeinsamen Vorgaben steht, z. B. `Write-Primzahlen -anzahl $anzahl`.
3. **Eingabeprüfung:** Die Generatoren verlassen sich darauf, dass ihr die Eingabe prüft. Ist die Anzahl keine ganze Zahl oder nicht grösser als 0, gebt ihr eine verständliche Meldung aus und ruft keinen Generator auf.
4. Eine ungültige Menüauswahl (z. B. `7` oder `abc`) führt zu einer Meldung und das Menü erscheint wieder.

### Hinweise
- Für das Menü eignen sich eine `do … while`-Schleife und ein `switch`.
- `Read-Host` liefert immer einen Text. Mit `[int]::TryParse($eingabe, [ref]$anzahl)` prüft ihr, ob sich der Text in eine Zahl umwandeln lässt. `[int]$eingabe` würde bei `abc` einen Fehler auslösen.
- Ihr müsst nicht warten, bis die anderen Gruppen fertig sind. Legt für den Anfang Platzhalter-Funktionen an, die nur `Write-Host "Generator X mit Anzahl $anzahl"` ausgeben, und ersetzt sie später durch die echten Dateien.

---

## Abgabe

- Gruppen 1–4 legen ihre Datei mit dem vorgegebenen Namen in den Ordner `Generatoren`, Gruppe 5 den `Launcher.ps1` in den Hauptordner.
- Startet `Launcher.ps1` und testet **alle** Menüpunkte, nicht nur euren eigenen. Testet auch ungültige Eingaben.
