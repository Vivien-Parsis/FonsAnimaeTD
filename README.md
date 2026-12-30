# FonsAnimaeTD

**FonsAnimaeTD** est un **Tower Defense 2D en pixel art** dans un univers **médiéval**, basé sur les **éléments** et leurs **synergies tactiques**.

Vous incarnez un **alchimiste / élémentaliste** chargé de défendre un **Cristal** sacré contre des vagues d'ennemis de plus en plus spécialisés. Le Cristal dispose d'un nombre de **PV variable selon la carte et vos bonus** ; s'il tombe à zéro, la partie est perdue. En canalisant et en combinant cinq éléments fondamentaux (**Eau**, **Air**, **Feu**, **Terre**, **Métal**) jusqu'aux paliers à 2 et 3 éléments, vous forgez des combos de contrôle, de fonte d'armure, de nettoyage de masse et d'exécution anti-boss.

Le jeu est conçu pour être exécutable directement dans un **navigateur Web** (desktop et mobile), en **application de bureau (Electron)** ou hébergé via un conteneur **Docker (Nginx Alpine)**.

> [!NOTE]
> **Statut du projet** : En cours de conception et d'initialisation. Ce `README.md` formalise la vision du jeu, la stack technique (**PixiJS + React + Vite + Electron + Docker**) et l'architecture cible avant le développement du moteur.

---

## Sommaire de la documentation du projet

- **[`tower.td`](tower.td)** — Catalogue complet des 14 tours (Tier 1, Tier 2, Tier 3), table des statuts/tags et points d'équilibrage ouverts.
- **[`TODO.md`](TODO.md)** — Feuille de route détaillée par phases de développement (moteur, cartes, vagues, mobs, tours, contrôles desktop/mobile, HUD, packaging).
- *Documents prévus* : `PROJECT.md` (cahier des charges détaillé), `SOURCE.md` (registre des assets et licences), guides `config/`, `maps/` et `i18n/`.

---

## Fonctionnement du jeu

### 1. Objectif, Cartes & Modes de jeu
- **Défense du Cristal** : En tant qu'alchimiste/élémentaliste, vous protégez un **Cristal** situé au bout du ou des chemins. Ses **PV initiaux dépendent de la carte choisie et des bonus actifs** (reliques, améliorations). Chaque ennemi qui atteint le Cristal lui inflige des dégâts.
- **Cartes à un ou plusieurs chemins** : Les champs de bataille médiévaux proposent des tracés variés (chemin unique, multi-spawns, embranchements) déclinés en **plusieurs thèmes visuels** (remparts, forêt/marais, terres volcaniques, cols enneigés...).
- **Deux modes de progression** :
  - **Cartes à nombre de vagues fixe** : Résister jusqu'à la dernière vague (et son boss final) pour remporter la victoire.
  - **Cartes Endless (infinies)** : Survivre au plus grand nombre de vagues possible face à une difficulté croissante et battre votre record.

### 2. Contrôles & Ergonomie (Clavier/Souris & Mobile)
> **Multi-supports** : **FonsAnimaeTD** est pensé pour être jouable aussi bien sur **ordinateur (clavier + souris)** que sur **mobile / tablette (tactile)**.

| Action | Desktop (Clavier / Souris) | Mobile (Tactile) | Détail |
| :--- | :--- | :--- | :--- |
| **Sélectionner / Placer** | `Clic gauche` | `Tap` (+ validation) | Pose une tour sur une case constructible ou inspecte une tour existante |
| **Annuler / Désélectionner** | `Clic droit` ou `Échap` | `Tap` hors zone / bouton | Annule le placement en cours ou ferme le panneau contextuel |
| **Raccourcis tours de base** | `1` à `5` | Barre tactile HUD | Sélectionne rapidement Eau, Air, Feu, Terre ou Métal |
| **Vitesse de simulation** | `Espace` / Bouton HUD | Bouton HUD | Alterne pause tactique et accélération (`×1`, `×2`) |
| **Pause / Menu** | `Échap` | Bouton HUD | Met la simulation en pause et ouvre le menu |
| **Plein écran** | `F11` (Electron) / Menu | — | Bascule entre mode fenêtré et plein écran |

### 3. Tours & Combinaisons élémentaires
Le cœur du gameplay repose sur **5 tours de base** et leurs **combinaisons à 2 et 3 éléments** (détail complet dans [`tower.td`](tower.td)) :

#### Tours de base (Tier 1)
1. **Eau** : Contrôle doux en zone (AoE), cadence lente, portée moyenne ; applique un ralentissement plafonné et pose le tag `Trempé`.
2. **Air** : Pression et finition à cadence très rapide et longue portée, avec de faibles dégâts directs.
3. **Feu** : DPS régulier à cadence et portée moyennes ; inflige un coup direct et un DoT (`Brûlé`).
4. **Terre** : Burst et anti-blindage en zone à cadence très lente et portée courte à moyenne ; applique `Fracturé`.
5. **Métal** : Précision anti-élite à longue portée ; tir perçant ignorant une part d'armure (quasi aucune AoE).

#### Combinaisons à 2 éléments (Tier 2)
- **Foudre** (*Air + Eau*) : Chaîne d'éclairs avec bonus de dégâts sur les cibles `Trempées`.
- **Magma** (*Feu + Terre*) : Zone persistante au sol combinant DoT et fonte limitée de l'armure.
- **Glace** (*Eau + Air*) : Gel court (1 fois par mob) ouvrant une vulnérabilité au prochain gros coup.
- **Ronce** (*Terre + Eau*) : Relie 2 à 3 mobs pour partager une part des dégâts et appliquer un bref enracinement (1 fois par mob avec cooldown).
- **Magnétisme** (*Métal + Air*) : Tir en ligne droite retirant un pourcentage d'armure au premier impact.

#### Combinaisons à 3 éléments (Tier 3)
- **Tempête** (*Eau + Air + Feu*) : Nettoyage de masse mêlant frappes en chaîne et surcharges alternant `Trempé` et `Brûlé`.
- **Obsidienne** (*Terre + Feu + Métal*) : Exécution monocible consommant `Fracturé` et `Brûlé` pour un gros coup critique anti-boss.
- **Pergélisol** (*Eau + Terre + Air*) : Contrôle de masse figeant brièvement les non-boss (1 fois) et appliquant une vulnérabilité physique.
- **Impulsion** (*Eau + Air + Métal*) : Tour tactique à onde courte coupant temporairement les plaques ou boucliers réactifs des cibles `Trempées` et propageant un arc léger.

### 4. Statuts & Synergies
Les tours ne se contentent pas d'additionner des dégâts bruts : elles préparent et exploitent des états partagés sur les ennemis :

| Tag / Statut | Posé par | Exploité / Consommé par | Effet |
| :--- | :--- | :--- | :--- |
| `Trempé` | Eau, Tempête | Foudre, Tempête, Impulsion | Amplifie la Foudre, alimente les surcharges et permet la coupure des boucliers/plaques. |
| `Brûlé` | Feu, Tempête | Tempête, Obsidienne | Dégâts sur la durée (DoT) ; consommé par Obsidienne pour son critique. |
| `Fracturé` | Terre | Obsidienne | Affaiblissement anti-blindage ; consommé par Obsidienne pour son critique. |
| `Gel` / `Figé` | Glace, Pergélisol | Tours de burst / DPS physique | Immobilisation courte (1 fois par mob ; non-boss pour Pergélisol) + vulnérabilité. |
| `Enracinement` | Ronce | Partage de dégâts | Bref arrêt du déplacement (1 fois par mob avec cooldown). |

### 5. Ennemis, Blindage & Vagues *(à détailler)*
La diversité des tours répond à plusieurs archétypes de menaces prévus :
- **Mobs standards & essaims** : Contenus par le contrôle de zone (**Eau**, **Tempête**, **Pergélisol**) et finis par **Air**.
- **Blindés & Élites** : Affaiblis par **Terre**, **Magma**, **Magnétisme** et percés par **Métal**.
- **Cibles à plaques / boucliers réactifs** : Neutralisés tactiquement par **Impulsion** sur cible `Trempée`.
- **Boss** : Immunisés à certains contrôles de masse (ex. gel de **Pergélisol**) et cibles privilégiées du combo d'exécution **Obsidienne**.

### 6. Séparation Moteur 2D (PixiJS) & HUD (React)
L'architecture sépare strictement trois couches :
- **Simulation (TypeScript pur)** : Boucle déterministe, grille, pathfinding, vagues, statuts, cooldowns et calculs de dégâts — sans dépendance au rendu et testable unitairement.
- **Rendu Pixel Art 2D (PixiJS)** : Affichage WebGL/WebGPU haute performance (`scaleMode: 'nearest'`, `roundPixels: true`) de la carte, des tours, des mobs, des projectiles et des effets élémentaires (chaînes, zones persistantes, ondes).
- **Interface & HUD (React)** : Couche DOM superposée au canvas gérant les barres de ressources/vagues, la roue ou grille de construction, l'arbre de combinaisons élémentaires, les tooltips de statuts, les paramètres et les écrans de menu.

---

## Configuration & Personnalisation (JSON — architecture prévue)

Comme pour mes projets précédents, l'équilibrage du jeu a vocation à être piloté par des fichiers JSON validés au démarrage, sans modifier le code du moteur :

| Fichier prévu | Contenu |
| :--- | :--- |
| `config/towers.json` | Coûts, dégâts, portées, cadences, recettes de fusion et paramètres des statuts de chaque tour. |
| `config/enemies.json` | PV, vitesse, armure, boucliers/plaques réactives, immunités aux contrôles et récompenses. |
| `config/waves.json` | Composition des vagues, cadence d'apparition, scaling et paliers de boss. |
| `config/settings.json` | Paramètres par défaut (volume, affichage pixel-perfect, langue, accessibilité). |
| `maps/*.json` | Définition des cartes : thème médiéval, mode (`fixed` ou `endless`), PV de base du Cristal, un ou plusieurs chemins (spawns → Cristal) et emplacements constructibles. |

---

## Architecture cible du projet

```text
FonsAnimaeTD/
├── .gitignore
├── .dockerignore              # Fichiers exclus du contexte de build Docker
├── Dockerfile                 # Build multi-stage (Node/Vite + serveur Nginx Alpine)
├── package.json               # Dépendances (PixiJS, React, Vite, TypeScript, Electron)
├── vite.config.ts             # Configuration Vite (base relative './' compatible Electron)
├── electron/
│   ├── main.ts                # Processus principal Electron (fenêtre, plein écran F11)
│   └── preload.ts             # Pont IPC sécurisé (contextBridge)
├── index.html                 # Point d'entrée HTML5 (canvas PixiJS + racine React)
├── README.md                  # Documentation générale, architecture et déploiement
├── TODO.md                    # Feuille de route et étapes de développement
├── tower.td                   # Catalogue formalisé des tours et synergies élémentaires
├── public/                    # Icônes statiques et assets publics
└── src/
    ├── main.tsx               # Montage de l'application React et initialisation du moteur
    ├── config/                # Fichiers JSON d'équilibrage (towers, enemies, waves, settings)
    ├── maps/                  # Cartes au format JSON
    ├── i18n/                  # Traductions (fr.json, en.json)
    ├── assets/                # Spritesheets pixel art, tilesets, palette et sons
    ├── engine/                # Noyau de jeu indépendant de React
    │   ├── core/              # GameLoop, EventBus / Store pont vers React, SaveManager
    │   ├── simulation/        # Grille, pathfinding, tours, combats, statuts, vagues
    │   └── renderer/          # Scène PixiJS, caméras, sprites pixel art, VFX élémentaires
    └── ui/                    # Couche HUD & menus en React
        ├── components/        # HUD ressources/vague, panneau tour, recettes, tooltips
        ├── screens/           # Menu principal, sélection de carte, pause, Game Over
        └── styles/            # Styles pixel art du HUD et des overlays
```

---

## Prérequis & Installation

- **[Node.js](https://nodejs.org/)** (version 18 ou supérieure recommandée) et **npm**.

Une fois le socle Node/Vite initialisé, installez les dépendances à la racine du projet :

```bash
npm install
```

---

## Lancement & Packaging *(commandes cibles)*

### 1. Version Web (Navigateur)

```bash
# Serveur de développement Vite avec rechargement à chaud (http://localhost:5173)
npm run dev

# Build optimisé de production dans dist/
npm run build

# Prévisualisation locale du build de production
npm run preview
```

### 2. Version Bureau (Electron)

```bash
# Compiler l'application et lancer la fenêtre Electron en local
npm run electron

# Générer le package bureau autonome
npm run electron:build
```

### 3. Déploiement avec Docker (Hébergement Web)

Le projet s'appuiera sur un `Dockerfile` multi-stage compilant l'application frontend avec `node:20-alpine` puis servant les fichiers statiques via `nginx:alpine` :

```bash
# 1. Construire l'image Docker
docker build -t fonsanimaetd .

# 2. Lancer le conteneur sur le port 8080
docker run -d -p 8080:80 --name fonsanimaetd fonsanimaetd
```

Le jeu sera alors accessible sur `http://localhost:8080`.

---

## Mode Débogage *(prévu)*

Un panneau de débogage activable en jeu (`F3` ou depuis la console DevTools `F12`) permettra d'inspecter en temps réel les FPS, le nombre d'entités/projectiles actifs, les portées des tours, les chemins calculés et les statuts appliqués aux ennemis, ainsi que de déclencher des vagues ou créditer des ressources pour les tests d'équilibrage.

---

## Clarification sur l'usage de l'IA

Ce projet est conçu et développé avec l'assistance d'outils d'**intelligence artificielle générative** (assistants de code IA) dans le cadre d'une démarche d'ingénierie dirigée par l'humain :

- **Conception & Direction humaine** : Le concept original, le système de combinaisons élémentaires ([`tower.td`](tower.td)), les mécaniques de synergies, l'équilibrage, la direction artistique pixel art et les validations fonctionnelles sont définis et pilotés par l'auteur du projet.
- **Accompagnement technique par l'IA** : L'IA intervient comme copilote pour structurer l'architecture modulaire TypeScript / PixiJS / React, accélérer l'implémentation du moteur et du HUD, et formaliser la documentation technique.

---

## Technologies principales

- **Moteur de rendu 2D Pixel Art** : [PixiJS](https://pixijs.com/) (WebGL / WebGPU, rendu `nearest-neighbor` & `roundPixels`)
- **Interface & HUD** : [React](https://react.dev/) (overlay DOM découplé du canvas)
- **Langage & Bundler Web** : [TypeScript](https://www.typescriptlang.org/) & [Vite](https://vitejs.dev/)
- **Application Desktop** : [Electron](https://www.electronjs.org/) & `electron-builder`
- **Conteneurisation Web** : [Docker](https://www.docker.com/) (`node:20-alpine` + `nginx:alpine`)
