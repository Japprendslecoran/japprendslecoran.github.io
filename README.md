# Application Android « J'apprends le Coran »

Ouvre https://japprendslecoran.github.io en plein écran dans Chrome (Trusted Web Activity).
GitHub fabrique les fichiers non signés à chaque envoi sur cette branche et les dépose dans
la branche `android-build`. La signature se fait ensuite hors de GitHub : la clé n'est
jamais dans ce dépôt, qui est public.

Pour une nouvelle version : augmenter `versionCode` et `versionName` dans `app/build.gradle`.
