# Fibonacci
 
function Write-Fibonacci {
    param(
        [Parameter(Mandatory = $true)]
        [int]$anzahl
    )
 
    [long]$vorherige = 0
    [long]$aktuelle = 1
 
    for ($index = 0; $index -lt $anzahl; $index++) {
        Write-Host $aktuelle
        $naechste = $vorherige + $aktuelle
        $vorherige = $aktuelle
        $aktuelle = $naechste
    }
}
 
 