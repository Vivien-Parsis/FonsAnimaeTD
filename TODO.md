# FonsAnimaeTD — Feuille de route & TODO

Ce fichier recense les grandes étapes de développement de **FonsAnimaeTD** (Tower Defense 2D pixel art médiéval/alchimiste sous **PixiJS + React + Vite + Electron + Docker**).

---

## Phase 0 — Conception & Équilibrage initial

- [ ] Arbitrer les points ouverts de [`tower.td`](tower.td) (notamment le doublon de recette `Foudre` / `Glace` et la mécanique de fusion/transmutation des tours).
- [ ] Définir les premières valeurs numériques (`Coût`, `Dégâts`, `Portée`, `Cadence`, durées et plafonds de statuts) dans un format JSON cible.
- [ ] Définir l'économie de partie (ressources de départ, gain par mob / fin de vague, taux de remboursement à la vente).
- [ ] Définir le système du **Cristal** (PV de base par carte, types de bonus/reliques alchimiques pouvant augmenter les PV ou offrir des effets passifs).
- [ ] Lister les archétypes d'ennemis (standards, rapides, blindés, élites, ennemis à plaques/boucliers réactifs, boss).

---

## Phase 1 — Socle technique & Architecture

- [ ] Initialiser le projet **Node.js + Vite + TypeScript + React + PixiJS**.
- [ ] Configurer le rendu pixel art dans PixiJS (`scaleMode: 'nearest'`, `roundPixels: true`, gestion du ratio d'écran desktop et mobile).
- [ ] Mettre en place l'architecture découplée :
  - [ ] `src/engine/simulation/` (logique pure TypeScript, sans dépendance React ni PixiJS).
  - [ ] `src/engine/renderer/` (scène PixiJS, couches carte / tours / mobs / projectiles / VFX).
  - [ ] `src/ui/` (HUD et menus React en overlay).
- [ ] Créer le pont d'état / événements entre la simulation et le HUD React (sans sur-rendu inutile).
- [ ] Mettre en place le `ConfigLoader` avec validation des schémas JSON (`towers`, `enemies`, `waves`, `maps`, `settings`).

---

## Phase 2 — Cartes (Maps), Chemins, Thèmes & Cristal

- [ ] Concevoir le format de carte JSON supportant :
  - [ ] **Un ou plusieurs chemins** (plusieurs points de spawn, embranchements, convergence vers le Cristal).
  - [ ] Grille constructible, cases bloquées/décoratives et zones de chemin.
  - [ ] **PV de base du Cristal** configurables par carte.
  - [ ] **Mode de carte** : nombre de **vagues fixe** (victoire à la fin) ou **Endless** (vagues infinies & scoring).
- [ ] Implémenter le **Cristal** (PV initiaux = base de la carte + bonus, perte de PV selon le type d'ennemi qui atteint la fin du chemin, condition de défaite à 0 PV).
- [ ] Implémenter plusieurs **thèmes médiévaux** de cartes (ex. *Remparts du Royaume*, *Forêt & Marais*, *Citadelle Volcanique*, *Cols Enneigés*) avec leurs palettes et éléments visuels dédiés.
- [ ] Créer un premier lot de cartes jouables couvrant :
  - [ ] Carte simple (1 chemin, vagues fixes) pour prise en main.
  - [ ] Cartes intermédiaires/avancées (2+ chemins, vagues fixes).
  - [ ] Cartes dédiées au mode **Endless** (1 chemin et multi-chemins).

---

## Phase 3 — Mobs & Gestion des vagues

- [ ] Implémenter le système de déplacement des mobs le long de leur chemin assigné (interpolation fluide, progression % pour le ciblage).
- [ ] Implémenter les statistiques d'ennemis : PV, vitesse, armure (réduction de dégâts), plaques/boucliers réactifs, flag boss et immunités aux contrôles.
- [ ] Implémenter le gestionnaire de vagues (`WaveManager`) :
  - [ ] Vagues scriptées (cartes à nombre de vagues fixe) avec support des spawns multiples sur plusieurs chemins.
  - [ ] Scaling et génération procédurale pour les cartes **Endless** (paliers de difficulté et boss récurrents).
  - [ ] Compte à rebours entre vagues + bouton d'appel anticipé de la vague suivante (avec bonus éventuel).
- [ ] Afficher en jeu les barres de PV, d'armure/bouclier et les icônes de statuts actifs au-dessus des mobs.

---

## Phase 4 — Tours, Combats & Synergies élémentaires

- [ ] Implémenter le cycle de vie d'une tour : placement sur grille, sélection, prévisualisation de portée, modes de ciblage (premier, dernier, plus fort, plus proche), transmutation/amélioration et vente.
- [ ] Implémenter le moteur de statuts & synergies :
  - [ ] `Trempé`, `Brûlé` (DoT), `Fracturé`, `Gel` / `Figé` (1× par mob), `Enracinement` (1× par mob avec cooldown).
  - [ ] Ralentissement plafonné, fonte limitée d'armure, pourcentage d'armure ignoré/retiré, vulnérabilité physique / au prochain gros coup.
- [ ] Implémenter les **5 tours de base (Tier 1)** :
  - [ ] **Eau** (AoE lente, ralentissement plafonné, pose `Trempé`).
  - [ ] **Air** (cadence très rapide, longue portée, faibles dégâts directs).
  - [ ] **Feu** (coup direct + DoT `Brûlé`).
  - [ ] **Terre** (AoE très lente, burst anti-blindage, pose `Fracturé`).
  - [ ] **Métal** (longue portée, tir perçant ignorant une part d'armure, quasi aucune AoE).
- [ ] Implémenter les **5 combinaisons à 2 éléments (Tier 2)** :
  - [ ] **Foudre** (chaîne d'éclairs + bonus sur `Trempé`).
  - [ ] **Magma** (zone persistante au sol : DoT + fonte limitée d'armure).
  - [ ] **Glace** (gel court 1×/mob + vulnérabilité au prochain gros coup).
  - [ ] **Ronce** (lien 2–3 mobs avec partage de dégâts + bref enracinement avec cooldown).
  - [ ] **Magnétisme** (tir en ligne droite retirant un % d'armure au premier impact).
- [ ] Implémenter les **4 combinaisons à 3 éléments (Tier 3)** :
  - [ ] **Tempête** (frappes en chaîne + surcharges alternant `Trempé` et `Brûlé`).
  - [ ] **Obsidienne** (monocible consommant `Fracturé` et `Brûlé` pour un critique anti-boss).
  - [ ] **Pergélisol** (contrôle de masse figeant les non-boss 1× + vulnérabilité physique).
  - [ ] **Impulsion** (onde courte coupant plaques/boucliers réactifs sur `Trempé` + arc léger).
- [ ] Implémenter les **bonus du Cristal / de l'alchimiste** (PV bonus sur le Cristal, améliorations passives ou reliques).

---

## Phase 5 — Contrôles (Clavier/Souris & Mobile/Tactile)

- [ ] **Clavier & Souris (Desktop)** :
  - [ ] Sélection, placement (`Clic gauche`), annulation (`Clic droit` / `Échap`).
  - [ ] Aperçu au survol de la case (constructible/interdite) et cercle de portée.
  - [ ] Raccourcis clavier (`1`–`5` pour les tours de base, `Espace` pause/vitesse, `F11` plein écran Electron).
- [ ] **Mobile & Tactile** :
  - [ ] Interactions 100 % tactiles (tap sur case ou tour, prévisualisation de portée avec confirmation pour éviter les erreurs de pose).
  - [ ] Gestion responsive de la zone de jeu (orientation paysage/portrait, mise à l'échelle nette sans déformation, éventuel zoom/déplacement caméra sur petits écrans).
  - [ ] Contrôles HUD dimensionnés pour le doigt (zones tactiles généreuses, pas de dépendance au survol souris).
- [ ] Adaptation dynamique des tooltips et indications de commandes selon le périphérique actif (desktop vs tactile).

---

## Phase 6 — Interface, HUD (React) & Persistance

- [ ] HUD de partie : PV du Cristal, ressources/essence alchimique, vague actuelle (fixe `X / N` ou Endless `Vague X`), vitesse (`Pause`, `×1`, `×2`), lancement de la vague suivante.
- [ ] Barre de construction et panneau contextuel de tour (statistiques, sélecteur de ciblage, recettes de fusion disponibles, vente).
- [ ] Grimoire élémentaire accessible en jeu (rappel des recettes Tier 2 / Tier 3 et des synergies de statuts).
- [ ] Écrans de navigation :
  - [ ] Menu principal.
  - [ ] Sélecteur de cartes (aperçu du tracé, thème médiéval, mode Vagues fixes / Endless, PV du Cristal, meilleur score / statut de complétion).
  - [ ] Écrans Pause, Victoire (vagues fixes), Défaite / Récapitulatif Endless.
  - [ ] Menu Paramètres (audio, affichage, langue, options d'accessibilité).
- [ ] Internationalisation (`fr.json`, `en.json`) et sauvegarde locale versionnée (`localStorage` : progression, records Endless, réglages).

---

## Phase 7 — Pixel Art (Thème Médiéval / Alchimiste), VFX & Audio

- [ ] Définir la palette de couleurs et la charte pixel art médiévale/élémentaire.
- [ ] Créer/intégrer les sprites pixel art :
  - [ ] Cristal (animations et états visuels selon ses PV restants).
  - [ ] 14 tours alchimiques (socles, cristaux/creusets, animations de tir).
  - [ ] Ennemis (marche, blindage, bouclier, boss) et projectiles.
  - [ ] Tilesets et décors pour chaque thème de carte.
- [ ] Développer les VFX PixiJS des effets élémentaires (éclaboussures, chaînes d'éclairs, flaques de magma, cristaux de glace, liens de ronces, rayons magnétiques, ondes d'impulsion).
- [ ] Ajouter le système audio (effets sonores des tirs, impacts, statuts, fusions, dégâts au Cristal et ambiance médiévale).

---

## Phase 8 — Débogage, Tests & Déploiement

- [ ] Implémenter l'overlay de débogage (`F3` + commandes console `debug()`) : FPS, entités actives, affichage des chemins/portées, outils de test (vague suivante, ressources, spawn ciblé).
- [ ] Écrire des tests unitaires sur la simulation (`vitest`) : calcul d'armure, synergies (`Trempé`+`Foudre`, `Fracturé`+`Brûlé`+`Obsidienne`, etc.), cooldowns 1×/mob, pathfinding multi-chemins, victoire/défaite.
- [ ] Configurer le packaging **Electron** (`electron/main.ts`, `preload.ts`, build exécutable bureau).
- [ ] Configurer la conteneurisation **Docker** (`Dockerfile` multi-stage `node:20-alpine` + `nginx:alpine`, `.dockerignore`).
- [ ] Faire une passe d'équilibrage complète (vagues fixes & courbe Endless) et valider la jouabilité sur navigateur desktop, mobile et Electron.
