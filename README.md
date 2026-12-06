# 💾 Script de sauvegarde automatique (Bash + cron)

Script Bash qui sauvegarde un dossier dans une archive compressée horodatée,
vérifie le bon déroulement de chaque sauvegarde et l'enregistre dans un fichier de log.
Il est lancé automatiquement chaque soir grâce à **cron**.

## ⚙️ Fonctionnement
1. **Vérifie** que le dossier à sauvegarder existe (sinon : erreur dans le log et arrêt du script)
2. **Crée** le dossier de destination s'il n'existe pas
3. **Archive et compresse** le dossier avec `tar` (`.tar.gz`), avec la date et l'heure dans le nom
4. **Contrôle** le succès de l'archivage (code de retour `$?`)
5. **Journalise** le résultat (OK ou ERREUR, avec l'heure) dans `backup.log`

## 🗂️ Exemple de résultat
```
sauvegardes/
├── sauvegarde_2026-11-28_17-34.tar.gz
├── sauvegarde_2026-11-28_17-36.tar.gz
└── sauvegarde_2026-11-28_17-38.tar.gz
```

Extrait de `backup.log` :

```
Sat Nov 28 17:30:01 +00 2026 : ERREUR - le dossier /home/douae/projet_data n'existe pas
Sat Nov 28 17:34:01 +00 2026 : OK - sauvegarde créée : /home/douae/sauvegardes/sauvegarde_2026-11-28_17-34.tar.gz
```

## 🚀 Utilisation

```bash
chmod +x backup.sh     # rendre le script exécutable
./backup.sh            # lancer une sauvegarde manuelle
```

Planification quotidienne à 23h avec cron (`crontab -e`) :

```
0 23 * * * /home/douae/backup.sh
```

## 🧪 Tests réalisés
- Sauvegarde manuelle : archive créée et ligne OK dans le log
- **Cas d'erreur** : dossier source déplacé → ligne ERREUR dans le log, arrêt propre du script
- Automatisation : exécution par cron toutes les 2 minutes, puis passage à une exécution quotidienne

## 🛠️ Notions utilisées
Bash · variables · substitution de commande `$( )` · conditions `if` · code de retour `$?` · redirection `>>` · permissions `chmod` · `tar` · `cron` · Ubuntu (WSL)

## 👩‍💻 Auteure
**Douae Ait Taleb** — élève ingénieure en Smart Supply Chain & Logistics, ENSIAS
