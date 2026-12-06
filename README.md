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
