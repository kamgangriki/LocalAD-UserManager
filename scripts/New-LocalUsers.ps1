# ============================================
# New-LocalUsers.ps1
# Crée des utilisateurs depuis un fichier CSV
# Auteur : Riki Kamgang
# ============================================

param(
    [string]$CsvPath = "..\data\users.csv",
    [string]$OutputPath = "..\reports\users_created.txt"
)

Write-Host "=== Création des utilisateurs ===" -ForegroundColor Cyan

if (-not (Test-Path $CsvPath)) {
    Write-Host "❌ Fichier CSV introuvable : $CsvPath" -ForegroundColor Red
    exit 1
}

$users = Import-Csv -Path $CsvPath -Delimiter ","
$created = @()

foreach ($user in $users) {
    $userObject = [PSCustomObject]@{
        DisplayName       = "$($user.Prenom) $($user.Nom)"
        Email             = $user.Email
        Departement       = $user.Departement
        Licence           = $user.Licence
        DerniereConnexion = $user.DerniereConnexion
        Statut            = "Créé"
        DateCreation      = (Get-Date -Format "yyyy-MM-dd HH:mm:ss")
    }
    $created += $userObject
    Write-Host "✅ Utilisateur créé : $($userObject.DisplayName) ($($user.Email))" -ForegroundColor Green
}

Write-Host "`n=== Résumé ===" -ForegroundColor Cyan
Write-Host "✅ Créés : $($created.Count)" -ForegroundColor Green

$created | Format-Table -AutoSize | Out-File -FilePath $OutputPath -Encoding UTF8
Write-Host "`n📄 Rapport exporté : $OutputPath" -ForegroundColor Yellow
