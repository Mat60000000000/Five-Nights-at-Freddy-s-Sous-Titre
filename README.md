# Sous-titres pour Five Nights at Freddy's

Traduit par **Mat60**. Mod non officiel pour les jeux FNAF sur PC (version Steam) :
sous-titres pour les appels, cassettes et dialogues, en **6 langues** : français, anglais, espagnol, italien, allemand et russe.

**Aucun fichier des jeux n'est inclus.** Il faut posséder le jeu ; l'installateur modifie votre propre `.exe`
(une copie de l'original est gardée à côté).

| Jeu | Dossier | Version du jeu (Steam) |
|---|---|---|
| Five Nights at Freddy's | `Five Nights at Freddy's Sous Titré/` | Steam actuelle |
| Five Nights at Freddy's 2 | `Five Nights at Freddy's 2 Sous Titré/` | 1.033 |
| Five Nights at Freddy's 3 | `Five Nights at Freddy's 3 Sous Titré/` | 1.032 |
| Five Nights at Freddy's: Sister Location | `Five Nights at Freddy's Sister Location Sous Titré/` | 1.121 |
| Freddy Fazbear's Pizzeria Simulator | `Five Nights at Freddy's Pizzeria Simulator Sous Titré/` | 1.023 |

## Installation
1. Ouvrez le dossier du jeu concerné.
2. Glissez le `.exe` du jeu sur `installer_soustitres_FR.bat`.
   (Steam : clic droit sur le jeu > Gérer > Parcourir les fichiers locaux pour trouver le `.exe`.)
3. Lancez le jeu normalement.

## Ce que fait le mod
- **Sous-titres en 6 langues**, synchronisés sur la voix des appels, cassettes et dialogues.
- **Menu MODE** (en haut à droite de l'écran titre) : sous-titres OUI / NON, **drapeaux** pour choisir la langue,
  vitesse de lecture. Dans Pizzeria Simulator (écran d'accueil sans souris), tout se fait au clavier.
- **Raccourcis clavier** :
  - **F7** : changer de langue
  - **F8** : vitesse de lecture (normale, confortable, lente)
  - **F9** : sous-titres OUI / NON
  - **F10** : mode calage (voir plus bas)
- **Plein écran fenêtré** : Alt+Tab ne réduit plus le jeu (désactivable, voir `config.ini`).
- **Souris gardée dans le jeu** : touche **Windows** ou **Alt+Tab** pour la libérer.
- **Liens vers les réseaux de Mat60** dans le menu MODE (ils s'ouvrent dans le navigateur seulement si vous cliquez dessus).

## Réglages : `config.ini`
Le mod crée un dossier par jeu dans `%APPDATA%` (par exemple `%APPDATA%\FNAF1_SousTitres`),
avec un `config.ini` modifiable dans le Bloc-notes :

| Réglage | Rôle |
|---|---|
| `touche` | touche on/off : 120 = F9, 121 = F10, 122 = F11 |
| `decalage_ms` | décalage des sous-titres en millisecondes |
| `taille` | taille du texte (millièmes de la hauteur de l'écran) |
| `marge_haut` | distance depuis le haut de l'écran (millièmes) |
| `fond` | fond noir derrière le texte : 0 = aucun, 255 = noir plein |
| `gras` | 1 = texte en gras |
| `largeur_max` | largeur maximale du texte, en % de l'écran |
| `plein_ecran_fenetre` | 1 = plein écran fenêtré, 0 = plein écran d'origine du jeu |

Ce dossier contient aussi un `log.txt` (journal technique, utile en cas de problème).

## Mode calage (F10) et sous-titres personnalisés
- Activez le mode calage avec **F10**, puis pendant un appel appuyez sur **Espace** au début de chaque phrase
  (**Retour arrière** pour effacer). Les nouveaux temps sont enregistrés dans des fichiers `nuitX.txt`.
- Vous pouvez aussi écrire vos propres sous-titres dans des fichiers `nuitX.txt`
  (format : `temps en secondes|texte`) : ils remplacent ceux intégrés au jeu.

## Antivirus
L'installateur utilise PowerShell et ajoute le mod dans le `.exe` du jeu. Certains antivirus peuvent
le signaler par erreur. Le mod n'utilise pas Internet : il n'envoie et ne télécharge rien.

## Désinstallation
Glissez le `.exe` sur `desinstaller_soustitres_FR.bat`, ou utilisez « Vérifier l'intégrité des fichiers » dans Steam.
Pour effacer aussi les réglages, supprimez le dossier `%APPDATA%\FNAFx_SousTitres` du jeu.

## Réseaux de Mat60
[YouTube](https://www.youtube.com/@Mat60000) · [Twitch](https://www.twitch.tv/mat6000000000) · [TikTok](https://www.tiktok.com/@mat60000) · [Kick](https://kick.com/mat60000000000) · [Discord](https://discord.gg/9UeS8X3ucY) · [X](https://x.com/Mat6000000000)