# ============================================
# Get-InactiveUsers.ps1
# Détecte les comptes inactifs depuis X jours
# Auteur : Riki Kamgang
# ============================================

param(
    [string]$CsvPath = "..\data\users.csv",
    [int]$JoursInactivite = 90
)

Write-Host "=== Détection des comptes inactifs (> $JoursInactivite jours) ===" -ForegroundColor Cyan

$users = Import-Csv -Path $CsvPath -Delimiter ","
$dateRef = (Get-Date).AddDays(-$JoursInactivite)
$inactifs = @()

foreach ($user in $users) {
    $dernierLogin = [datetime]$user.DerniereConnexion
    if ($dernierLogin -lt $dateRef) {
        $joursEcoules = ((Get-Date) - $dernierLogin).Days
        $inactifs += [PSCustomObject]@{
            Nom               = "$($user.Prenom) $($user.Nom)"
            Email             = $user.Email
            Departement       = $user.Departement
            DerniereConnexion = $user.DerniereConnexion
            JoursInactif      = $joursEcoules
            Action            = "À désactiver"
        }
        Write-Host "⚠️  $($user.Prenom) $($user.Nom) — inactif depuis $joursEcoules jours" -ForegroundColor Yellow
    }
}

if ($inactifs.Count -eq 0) {
    Write-Host "✅ Aucun compte inactif détecté." -ForegroundColor Green
} else {
    Write-Host "`n⚠️  $($inactifs.Count) compte(s) inactif(s) détecté(s)" -ForegroundColor Yellow
    $inactifs | Format-Table -AutoSize
}
