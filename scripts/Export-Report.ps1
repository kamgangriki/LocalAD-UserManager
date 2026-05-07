# ============================================
# Export-Report.ps1
# Génère un rapport HTML complet
# Auteur : Riki Kamgang
# ============================================

param(
    [string]$CsvPath = "..\data\users.csv",
    [int]$JoursInactivite = 90,
    [string]$OutputHtml = "..\reports\rapport.html"
)

$users = Import-Csv -Path $CsvPath -Delimiter ","
$dateRef = (Get-Date).AddDays(-$JoursInactivite)
$dateGeneration = Get-Date -Format "dd/MM/yyyy à HH:mm"

$totalUsers = $users.Count
$inactifs = $users | Where-Object { [datetime]$_.DerniereConnexion -lt $dateRef }
$actifs = $users | Where-Object { [datetime]$_.DerniereConnexion -ge $dateRef }
$licencesM365 = ($users | Where-Object { $_.Licence -eq "Microsoft365" }).Count
$licencesO365 = ($users | Where-Object { $_.Licence -eq "Office365" }).Count

$rowsActifs = ""
foreach ($u in $actifs) {
    $rowsActifs += "<tr><td>$($u.Prenom) $($u.Nom)</td><td>$($u.Email)</td><td>$($u.Departement)</td><td>$($u.Licence)</td><td>$($u.DerniereConnexion)</td><td><span class='badge actif'>Actif</span></td></tr>"
}

$rowsInactifs = ""
foreach ($u in $inactifs) {
    $jours = ((Get-Date) - [datetime]$u.DerniereConnexion).Days
    $rowsInactifs += "<tr class='inactif-row'><td>$($u.Prenom) $($u.Nom)</td><td>$($u.Email)</td><td>$($u.Departement)</td><td>$($u.Licence)</td><td>$($u.DerniereConnexion)</td><td><span class='badge inactif'>Inactif ($jours j)</span></td></tr>"
}

$html = @"
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Rapport Utilisateurs</title>
    <style>
        body { font-family: Segoe UI, sans-serif; background: #f4f6f9; padding: 20px; }
        h1 { color: #0078d4; }
        .subtitle { color: #666; font-size: 14px; margin-bottom: 30px; }
        .cards { display: flex; gap: 20px; margin-bottom: 30px; flex-wrap: wrap; }
        .card { background: white; border-radius: 8px; padding: 20px 30px; box-shadow: 0 2px 8px rgba(0,0,0,0.1); }
        .card h2 { font-size: 36px; margin: 0; color: #0078d4; }
        .card p { margin: 5px 0 0; color: #666; font-size: 14px; }
        .card.warning h2 { color: #e8a838; }
        .card.success h2 { color: #107c10; }
        table { width: 100%; border-collapse: collapse; background: white; border-radius: 8px; overflow: hidden; box-shadow: 0 2px 8px rgba(0,0,0,0.1); }
        th { background: #0078d4; color: white; padding: 12px 15px; text-align: left; }
        td { padding: 10px 15px; border-bottom: 1px solid #eee; font-size: 14px; }
        .inactif-row { background: #fff8f0; }
        .badge { padding: 4px 10px; border-radius: 12px; font-size: 12px; font-weight: bold; }
        .badge.actif { background: #dff6dd; color: #107c10; }
        .badge.inactif { background: #fed9cc; color: #d83b01; }
        h2.section { margin-top: 30px; color: #333; font-size: 18px; }
        .footer { margin-top: 30px; color: #999; font-size: 12px; }
    </style>
</head>
<body>
    <h1>📊 Rapport Utilisateurs — LocalAD-UserManager</h1>
    <p class="subtitle">Généré le $dateGeneration | Seuil inactivité : $JoursInactivite jours</p>
    <div class="cards">
        <div class="card"><h2>$totalUsers</h2><p>Utilisateurs total</p></div>
        <div class="card success"><h2>$($actifs.Count)</h2><p>Comptes actifs</p></div>
        <div class="card warning"><h2>$($inactifs.Count)</h2><p>Comptes inactifs</p></div>
        <div class="card"><h2>$licencesM365</h2><p>Licences M365</p></div>
        <div class="card"><h2>$licencesO365</h2><p>Licences O365</p></div>
    </div>
    <h2 class="section">✅ Comptes actifs</h2>
    <table><tr><th>Nom</th><th>Email</th><th>Département</th><th>Licence</th><th>Dernière connexion</th><th>Statut</th></tr>$rowsActifs</table>
    <h2 class="section">⚠️ Comptes inactifs</h2>
    <table><tr><th>Nom</th><th>Email</th><th>Département</th><th>Licence</th><th>Dernière connexion</th><th>Statut</th></tr>$rowsInactifs</table>
    <p class="footer">LocalAD-UserManager — Riki Kamgang | linkedin.com/in/rikikamgang</p>
</body>
</html>
"@

if (-not (Test-Path (Split-Path $OutputHtml))) { New-Item -ItemType Directory -Path (Split-Path $OutputHtml) | Out-Null }
$html | Out-File -FilePath $OutputHtml -Encoding UTF8
Write-Host "✅ Rapport généré : $OutputHtml" -ForegroundColor Green
Start-Process $OutputHtml
