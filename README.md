markdown# 🔧 LocalAD-UserManager

Collection de scripts PowerShell pour automatiser la gestion des utilisateurs et licences dans un environnement Microsoft 365 / Active Directory.

> 💡 Projet développé dans le cadre de ma formation en Mastère 2 Architecte Système Réseau et Sécurité, inspiré de mon expérience chez Marymount International School où j'ai migré 150+ utilisateurs vers Azure Active Directory.

---

## 📋 Fonctionnalités

| Script | Description |
|--------|-------------|
| `New-LocalUsers.ps1` | Création d'utilisateurs en masse depuis un fichier CSV |
| `Get-InactiveUsers.ps1` | Détection des comptes inactifs depuis X jours |
| `Export-Report.ps1` | Génération d'un rapport HTML complet et visuel |

---

## 📁 Structure du projet
LocalAD-UserManager/
│
├── data/
│   └── users.csv                  # Fichier d'entrée des utilisateurs
├── scripts/
│   ├── New-LocalUsers.ps1         # Création d'utilisateurs
│   ├── Get-InactiveUsers.ps1      # Détection des inactifs
│   └── Export-Report.ps1          # Génération du rapport HTML
└── reports/
├── rapport.html               # Rapport HTML généré automatiquement
└── users_created.txt          # Liste des utilisateurs créés

---

## ⚙️ Prérequis

- Windows 10 / 11
- PowerShell 5.1 ou PowerShell 7+
- Aucune dépendance externe — fonctionne nativement

---

## 🚀 Installation

```powershell
# Cloner le repo
git clone https://github.com/kamgangriki/LocalAD-UserManager.git
cd LocalAD-UserManager

# Autoriser l'exécution des scripts
Set-ExecutionPolicy -Scope CurrentUser -ExecutionPolicy RemoteSigned
```

---

## 📖 Utilisation

### 1️⃣ Préparer le fichier CSV

Editez `data/users.csv` avec vos utilisateurs :

```csv
Prenom,Nom,Email,Departement,Licence,DerniereConnexion
Alice,Martin,alice.martin@entreprise.fr,RH,Microsoft365,2026-01-15
Bob,Dupont,bob.dupont@entreprise.fr,Finance,Office365,2026-03-28
```

### 2️⃣ Créer les utilisateurs

```powershell
cd scripts
.\New-LocalUsers.ps1
```

**Résultat :**
=== Création des utilisateurs ===
✅ Utilisateur créé : Alice Martin (alice.martin@entreprise.fr)
✅ Utilisateur créé : Bob Dupont (bob.dupont@entreprise.fr)
=== Résumé ===
✅ Créés : 2
📄 Rapport exporté : ..\reports\users_created.txt

### 3️⃣ Détecter les comptes inactifs

```powershell
.\Get-InactiveUsers.ps1 -JoursInactivite 90
```

**Résultat :**
=== Détection des comptes inactifs (> 90 jours) ===
⚠️  Alice Martin — inactif depuis 112 jours
⚠️  Clara Bernard — inactif depuis 157 jours
⚠️  2 compte(s) inactif(s) détecté(s)

### 4️⃣ Générer le rapport HTML

```powershell
.\Export-Report.ps1
```

Le rapport s'ouvre automatiquement dans votre navigateur ! 🌐

---

## 📊 Aperçu du rapport HTML

Le rapport généré affiche :

- 📊 **Cartes de statistiques** : total utilisateurs, actifs, inactifs, licences M365/O365
- ✅ **Tableau des comptes actifs** avec badge vert
- ⚠️ **Tableau des comptes inactifs** avec nombre de jours d'inactivité

---

## 🛠️ Technologies utilisées

![PowerShell](https://img.shields.io/badge/PowerShell-5391FE?style=for-the-badge&logo=powershell&logoColor=white)
![Windows](https://img.shields.io/badge/Windows-0078D6?style=for-the-badge&logo=windows&logoColor=white)
![Microsoft 365](https://img.shields.io/badge/Microsoft_365-D83B01?style=for-the-badge&logo=microsoft-office&logoColor=white)
![HTML5](https://img.shields.io/badge/HTML5-E34F26?style=for-the-badge&logo=html5&logoColor=white)

---

## 🔮 Évolutions prévues

- [ ] Connexion à **Microsoft Graph API** pour Azure AD réel
- [ ] Attribution automatique de licences M365
- [ ] Envoi du rapport par email via PowerShell
- [ ] Export en PDF
- [ ] Interface graphique (WPF)

---

## 👤 Auteur

**Riki Kamgang**
- 📧 rikikamgang@gmail.com
- 💼 [LinkedIn](https://linkedin.com/in/rikikamgang)
- 🎓 Mastère 2 Architecte Système Réseau et Sécurité — PMN Paris

---

## 📄 Licence

Ce projet est sous licence MIT — libre d'utilisation et de modification.
