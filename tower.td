# FonsAnimaeTD — Catalogue des Tours

> Les valeurs numériques de **Coût**, **Dégâts**, **Portée** et **Cadence** marquées `TBD` seront équilibrées ultérieurement.

## Tours de base (Tier 1)

| Tour | Éléments | Rôle | Type d'attaque | Cadence | Portée | Dégâts | Coût | Effets, statuts & synergies |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Eau** | Eau | Contrôle doux | Zone (AoE) | Lente | Moyenne (`TBD`) | `TBD` | `TBD` | Applique un ralentissement plafonné ; pose le tag `Trempé`. |
| **Air** | Air | Pression / Finition | Coup direct | Très rapide | Longue (`TBD`) | Faibles directs (`TBD`) | `TBD` | Finition rapide sur cibles affaiblies. |
| **Feu** | Feu | DPS régulier | Coup direct + DoT | Moyenne | Moyenne (`TBD`) | Direct + DoT (`TBD`) | `TBD` | Inflige un coup direct et applique `Brûlé` (DoT). |
| **Terre** | Terre | Burst / Anti-blindage | Zone (AoE) | Très lente | Courte à moyenne (`TBD`) | Burst (`TBD`) | `TBD` | Frappe en zone et applique `Fracturé`. |
| **Métal** | Métal | Précision / Anti-élite | Tir perçant (quasi aucune AoE) | `TBD` | Longue (`TBD`) | `TBD` | `TBD` | Ignore une part d'armure. |

## Combinaisons à 2 éléments (Tier 2)

| Tour | Éléments | Rôle | Type d'attaque | Cadence | Portée | Dégâts | Coût | Effets, statuts & synergies |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Foudre** * | Air + Eau | Dégâts en chaîne | Chaîne d'éclairs | `TBD` | `TBD` | `TBD` | `TBD` | Déclenche une chaîne d'éclairs ; bonus de dégâts sur les cibles `Trempées`. |
| **Magma** | Feu + Terre | Zone persistante / Anti-armure | Zone persistante au sol | `TBD` | `TBD` | DoT de zone (`TBD`) | `TBD` | Combine DoT et fonte limitée de l'armure. |
| **Glace** * | Eau + Air | Contrôle / Setup burst | `TBD` | `TBD` | `TBD` | `TBD` | `TBD` | Applique un gel court (1 fois par mob) et ouvre une vulnérabilité au prochain gros coup. |
| **Ronce** | Terre + Eau | Contrôle / Partage de dégâts | Lien (2 à 3 cibles) | `TBD` | `TBD` | `TBD` | `TBD` | Relie 2 à 3 mobs pour partager une part des dégâts ; bref enracinement (1 fois par mob avec cooldown). |
| **Magnétisme** | Métal + Air | Anti-armure / Percée | Tir en ligne droite | `TBD` | `TBD` | `TBD` | `TBD` | Retire un pourcentage d'armure au premier impact. |

## Combinaisons à 3 éléments (Tier 3)

| Tour | Éléments | Rôle | Type d'attaque | Cadence | Portée | Dégâts | Coût | Effets, statuts & synergies |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Tempête** | Eau + Air + Feu | Nettoyage de masse | Frappes en chaîne + surcharges | `TBD` | `TBD` | `TBD` | `TBD` | Combine frappes en chaîne et surcharges alternant `Trempé` et `Brûlé`. |
| **Obsidienne** | Terre + Feu + Métal | Exécution / Anti-boss | Monocible | `TBD` | `TBD` | Gros critique (`TBD`) | `TBD` | Consomme `Fracturé` et `Brûlé` pour déclencher un gros coup critique anti-boss. |
| **Pergélisol** | Eau + Terre + Air | Contrôle de masse | Zone (masse) | `TBD` | `TBD` | `TBD` | `TBD` | Fige brièvement les non-boss (1 fois) et applique une vulnérabilité physique. |
| **Impulsion** | Eau + Air + Métal | Tactique / Anti-bouclier | Onde courte + arc léger | `TBD` | Courte (`TBD`) | `TBD` | `TBD` | Coupe temporairement les plaques ou boucliers réactifs des cibles `Trempées` et propage un arc léger. |

## Statuts & Tags référencés

| Tag / Statut | Posé par | Exploité / Consommé par | Effet |
| :--- | :--- | :--- | :--- |
| `Trempé` | Eau, Tempête | Foudre (bonus dégâts), Tempête (surcharge), Impulsion (coupe boucliers/plaques) | Marqueur élémentaire d'eau. |
| `Brûlé` | Feu, Tempête | Tempête (surcharge), Obsidienne (consommé pour critique) | Dégâts sur la durée (DoT). |
| `Fracturé` | Terre | Obsidienne (consommé pour critique) | Affaiblissement lié à l'anti-blindage. |
| `Gel` / `Figé` | Glace, Pergélisol | — | Immobilisation courte (1 fois par mob ; non-boss pour Pergélisol). |
| `Enracinement` | Ronce | — | Bref arrêt du déplacement (1 fois par mob avec cooldown). |

## Points ouverts à arbitrer

- **\* Doublon de recette (Tier 2)** : **Foudre** (`Air + Eau`) et **Glace** (`Eau + Air`) partagent actuellement la même paire d'éléments (à différencier par recette, par choix de branchement, ou par ordre de fusion).
- **Équilibrage** : définir les valeurs numériques (`Coût`, `Dégâts`, `Portée`, `Cadence`, durées et plafonds de statuts).
