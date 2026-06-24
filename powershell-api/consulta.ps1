param(
    [string]$ip
)

try {

    $oidAtual = "1.3.6.1.2.1.43.11.1.1.9.1.1"
    $oidMax   = "1.3.6.1.2.1.43.11.1.1.8.1.1"
    $oidCont  = "1.3.6.1.2.1.43.10.2.1.4.1.1"

    $tonerAtualRaw = snmpget -v1 -c public $ip $oidAtual 2>$null
    $tonerMaxRaw   = snmpget -v1 -c public $ip $oidMax 2>$null
    $contadorRaw   = snmpget -v1 -c public $ip $oidCont 2>$null

    if (-not $tonerAtualRaw -or -not $tonerMaxRaw) {
        throw "SNMP sem resposta"
    }

    # extrai só números com regex (mais seguro que split)
    $tonerAtual = [regex]::Match($tonerAtualRaw, "\d+").Value
    $tonerMax   = [regex]::Match($tonerMaxRaw, "\d+").Value
    $contador   = [regex]::Match($contadorRaw, "\d+").Value

    if (-not $tonerAtual -or -not $tonerMax) {
        throw "Valores inválidos SNMP"
    }

    $tonerAtual = [int]$tonerAtual
    $tonerMax   = [int]$tonerMax

    if ($tonerAtual -le 0 -or $tonerMax -le 0) {
        $toner = "CRÍTICO"
    }
    else {
        $porcentagem = [math]::Round(($tonerAtual / $tonerMax) * 100)

        if ($porcentagem -gt 100) {
            $porcentagem = 100
        }

        $toner = "$porcentagem%"
    }

    Write-Output "STATUS=ON"
    Write-Output "TONER=$toner"
    Write-Output "CONTADOR=$contador"

}
catch {

    Write-Output "STATUS=OFF"
    Write-Output "TONER=OFFLINE"
    Write-Output "CONTADOR=0"
}