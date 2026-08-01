<#
.SYNOPSIS
    Netzwerk- und IP-Diagnose-Tool für Systemintegrations-Projekte
.DESCRIPTION
    Dieses Skript berechnet Subnetzinformationen und prüft die Erreichbarkeit von Servern oder Ports.
#>

function Show-Menu {
    Clear-Host
    Write-Host "========================================" -ForegroundColor Cyan
    Write-Host "   A-Kenkes Netzwerk & System-Tool      " -ForegroundColor Yellow
    Write-Host "========================================" -ForegroundColor Cyan
    Write-Host "1. IP-Adresse anpingen (Ping Test)"
    Write-Host "2. TCP-Port auf Erreichbarkeit prüfen"
    Write-Host "3. Beenden"
    Write-Host "----------------------------------------"
}

do {
    Show-Menu
    $wahl = Read-Host "Bitte wählen Sie eine Option (1-3)"

    switch ($wahl) {
        '1' {
            $ziel = Read-Host "Geben Sie die IP-Adresse oder den Hostnamen ein"
            Write-Host "Teste Verbindung zu $ziel..." -ForegroundColor Yellow
            Test-Connection -ComputerName $ziel -Count 3
            Read-Host "Drücken Sie Enter, um fortzufahren..."
        }
        '2' {
            $ip = Read-Host "Ziel-IP oder Hostname"
            $port = Read-Host "Port (z. B. 80, 443, 3389)"
            Write-Host "Prüfe Port $port auf $ip..." -ForegroundColor Yellow
            try {
                $socket = New-Object System.Net.Sockets.TcpClient
                $socket.Connect($ip, $port)
                if ($socket.Connected) {
                    Write-Host "[ERFOLG] Port $port ist OFFEN auf $ip." -ForegroundColor Green
                    $socket.Close()
                }
            } catch {
                Write-Host "[FEHLER] Port $port ist GESCHLOSSEN oder nicht erreichbar." -ForegroundColor Red
            }
            Read-Host "Drücken Sie Enter, um fortzufahren..."
        }
        '3' {
            Write-Host "Programm wird beendet..." -ForegroundColor Cyan
        }
        default {
            Write-Host "Ungültige Auswahl. Bitte wählen Sie 1, 2 oder 3." -ForegroundColor Red
            Start-Sleep -Seconds 2
        }
    }
} until ($wahl -eq '3')
