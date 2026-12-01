function Write-GeradeZahlen {
    param(
        [Parameter(Mandatory)]
        [int]$anzahl
    )

     For ($i =1; $i -le $anzahl; $i++){
    $gz = $i *2
    write-Host $gz
     }

}


