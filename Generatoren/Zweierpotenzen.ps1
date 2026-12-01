
function Write-Zweierpotenzen {
    param(
        [Parameter(Mandatory)]
        [int]$anzahl
    )

    # Startwert der Zweierpotenzen
    [bigint]$zahl = 2

    # Schleife wird genau so oft ausgeführt wie angegeben
    for ($i = 1; $i -le $anzahl; $i++) {

        # Aktuelle Zweierpotenz ausgeben
        Write-Host $zahl

        # Zahl verdoppeln für den nächsten Durchlauf
        $zahl = $zahl * 2
    }
}
