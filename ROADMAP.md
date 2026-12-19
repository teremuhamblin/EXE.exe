# 🗺️ Feuille de route — EXE.exe (*Encrypted_X-Environnement*)

## ✅ v1.4 Stable *(Actuelle)*
- [x] Pièges actifs TCP / UDP sur les ports ciblés par vers, RAT et chevaux de Troie
- [x] Inspection noyau via `iphlpapi.dll` (corrélation PID sur ports 135, 139, 445, 3389)
- [x] Auto-blocage temps réel via `netsh advfirewall` (LAN préservé)
- [x] Durcissement Anti-Vers en 1 clic
- [x] Moniteur de processus (`Temp`, `Public`, `$Recycle.Bin`) avec hash SHA-256
- [x] Compilation 100 % autonome sans SDK via `build.bat` (`csc.exe`) & CI GitHub Actions

> Cette feuille de route décrit des intentions, pas des garanties. L'outil complète Microsoft Defender, un antivirus ou un EDR, et ne les remplace pas.

## ✅ v1.5 Stable *(Actuelle)*
- [x] Écouteurs (honeypots) TCP / UDP sur une liste de ports configurés (services Windows/réseau et ports supplémentaires)
- [x] Consultation de la table des connexions TCP IPv4 via `iphlpapi.dll` (`GetExtendedTcpTable`) avec récupération du PID lorsqu'il est disponible
- [x] Blocage d'adresse IP via des règles entrantes et sortantes du Pare-feu Windows (`netsh advfirewall`), selon les options actives
- [x] Durcissement entrant en 1 clic (règles de filtrage sur certains ports ciblés)
- [x] Surveillance de processus (`%TEMP%`, `Users\Public`, `$Recycle.Bin`) avec empreinte SHA-256
- [x] Notifications et état depuis l'interface et la zone de notification Windows
- [x] Compilation autonome sans SDK via `build.bat` (`csc.exe`, variable `CSC` supportée), avec compilation dans un fichier temporaire (le binaire précédent est conservé en cas d'échec)
- [x] CI GitHub Actions (`ci.yml`) et analyse CodeQL (`codeql.yml`)
- [x] Documentation du projet : sécurité, contribution, code de conduite, mainteneurs, historique des versions

## ✅ v1.5 Stable *(mise a jour)*
- [x] Écouteurs (honeypots) TCP / UDP sur une liste de ports configurés
- [x] Consultation de la table des connexions TCP IPv4 via `iphlpapi.dll` (`GetExtendedTcpTable`) avec PID lorsqu'il est disponible
- [x] Blocage d'adresse IP via le Pare-feu Windows (`netsh advfirewall`), selon les options actives
- [x] Durcissement entrant en 1 clic
- [x] Surveillance de processus (`%TEMP%`, `Users\Public`, `$Recycle.Bin`) avec empreinte SHA-256
- [x] Notifications depuis l'interface et la zone de notification Windows
- [x] Compilation autonome via `build.bat` (`csc.exe`, variable `CSC`), avec fichier temporaire
- [x] CI GitHub Actions (`ci.yml`) et analyse CodeQL (`codeql.yml`)
- [x] Documentation du projet (sécurité, contribution, code de conduite, mainteneurs, versions)

## 🚧 v1.6 *(Planifiée — Sécurité des actions)*
- [x] **Mode Observation (*Dry-Run*)** : alertes Toast sans blocage automatique, pour la phase de test
- [x] **Confirmation avant durcissement** : récapitulatif de l'impact avant toute modification du pare-feu
- [x] **Nettoyage en 1 clic** : bouton dans la zone de notification pour supprimer toutes les règles pare-feu créées par `EXE.exe`

## 🚧 v1.7 *(Planifiée — Configuration)*
- [x] **Configuration externe (`exe.config.json`)** : ports personnalisés
- [x] **Liste blanche** SHA-256 / IP pour limiter les faux positifs
- [x] **Gestion des ports indisponibles** : signalement clair des ports déjà utilisés ou inaccessibles

## 🚧 v1.8 *(Planifiée — Journalisation et tests)*
- [x] **Journaux exportables** : historique CSV des tentatives bloquées (`logs/`)
- [x] **Mode CLI `--self-test`** : tests automatisés non destructifs
- [x] Intégration de `--self-test` au workflow `ci.yml`

## 🚧 v1.9 *(Planifiée — Consolidation avant v2.0)*
- [x] **Support IPv6** pour la table des connexions (actuellement limitée à TCP IPv4)
- [x] **Checksum SHA-256** publié systématiquement avec chaque release
- [x] Mise à jour du README et de `VERSION.md` pour refléter les nouvelles options
- [x] Correction des bogues restants et gel des fonctionnalités avant v2.0

## 🔮 v2.0 *(Vision long terme)*
- [ ] Signature numérique du binaire via **SignPath Foundation** *(réduction des alertes SmartScreen)*
- [ ] Tableau de bord statistique léger intégré (connexions bloquées, ports les plus visés)
- [ ] Support de règles communautaires d'indicateurs de compromission (IoC)
