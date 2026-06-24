Add-Type -AssemblyName System.Web

$listener = New-Object System.Net.HttpListener
$listener.Prefixes.Add("http://+:8090/")
$listener.Start()

Write-Host "Servidor SNMP iniciado na porta 8090"

while ($listener.IsListening) {

    $context = $listener.GetContext()
    $request = $context.Request
    $response = $context.Response

    $ip = $request.QueryString["ip"]

    if (-not $ip) {
        $saida = '{"erro":"IP não informado"}'
    }
    else {

        $tonerAtual = snmpwalk -v 2c -c public $ip 1.3.6.1.2.1.43.11.1.1.9.1.1 2>$null
        $tonerMax = snmpwalk -v 2c -c public $ip 1.3.6.1.2.1.43.11.1.1.8.1.1 2>$null
        $contador = snmpwalk -v 2c -c public $ip 1.3.6.1.2.1.43.10.2.1.4.1.1 2>$null

        $tonerAtualNum = ([regex]::Match($tonerAtual, '\d+$')).Value
        $tonerMaxNum = ([regex]::Match($tonerMax, '\d+$')).Value
        $contadorNum = ([regex]::Match($contador, '\d+$')).Value

        $percentual = 0

        if ([int]$tonerMaxNum -gt 0) {
            $percentual = [math]::Round(
                ([int]$tonerAtualNum / [int]$tonerMaxNum) * 100
            )
        }

        $saida = @{
            ip = $ip
            toner = "$percentual%"
            contador = $contadorNum
            status = "ON"
        } | ConvertTo-Json
    }

    $buffer = [System.Text.Encoding]::UTF8.GetBytes($saida)

    $response.ContentLength64 = $buffer.Length
    $response.ContentType = "application/json"

    $response.OutputStream.Write($buffer, 0, $buffer.Length)
    $response.OutputStream.Close()
}