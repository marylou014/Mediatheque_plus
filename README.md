# 📚 Médiathèque+

Projet de base de données **MySQL** pour un réseau de médiathèques : on gère les agences, les œuvres, les exemplaires, les adhérents, les emprunts, les réservations, les transferts et les pénalités de retard.

Projet réalisé dans le cadre du BTS SIO SLAM (B2) à l'EPSI Montpellier.

---

## Ce que contient le projet

- **La structure de la base** : 15 tables avec clés primaires et étrangères, contraintes (`NOT NULL`, `UNIQUE`, `CHECK`) et index.
- **Un jeu de données fictives** qui couvre tous les cas du sujet : emprunts en cours et rendus, retards, exemplaire en maintenance, réservations en attente, plusieurs agences, œuvre sans exemplaire, etc.
- **15 requêtes SQL** (Q1 à Q15) : tris, jointures, agrégations, `LEFT JOIN`, `NOT EXISTS`.
- **Un compte rendu** avec le schéma, les scripts et les captures des résultats.

---

## 🛠️ Version de MySQL

**MySQL 8.0.16 ou plus.**
Avant cette version, les contraintes `CHECK` sont acceptées mais pas appliquées.

On peut lancer les scripts avec **MySQL Workbench** ou avec le client en ligne de commande.

---

## 🚀 Lancer le projet

Il faut exécuter les scripts **dans cet ordre** :

| Ordre | Script | Ce qu'il fait |
|---|---|---|
| 1 | `01_structure.sql` | Crée la base `mediatheque_plus`, les tables, les contraintes et les index. Il supprime les anciennes tables avant de les recréer : on peut donc le relancer sans problème. |
| 2 | `02_donnees.sql` | Insère le jeu de données fictives. |
| 3 | `03_requetes.sql` | Lance les 15 requêtes. |

Avec MySQL Workbench : on ouvre chaque fichier, puis on clique sur l'éclair ⚡ pour l'exécuter.

---

## ✅ Étapes de test

**1. Vérifier que les tables sont créées**

```sql
USE mediatheque_plus;
SHOW TABLES;
```

→ On doit voir **15 tables**.

**3. Lancer les 15 requêtes** (`03_requetes.sql`) et comparer avec les résultats attendus :

| Requête | Résultat attendu |
|---|---|
| Q1 | on retrouve tout les adherent ranger par ordre alphabétique |
| Q2 | on retrouve tout les adherent avec sa catégorie et et la durée des prets |
| Q3 | 9 disponibles, 5 empruntés, 1 en maintenance, 1 en transfert |
| Q4 et Q9 | 5 emprunts en cours |
| Q5 | les oeuvres et leurs auteurs |
| Q6 | 9 adhérents actifs |
| Q7 | 1 adhérent : Paul Lambert |
| Q8 | Centre 8, Antigone 4, Castelnau 4 |
| Q10 | 4 réservations en attente (n° 1, 2, 3, 4) |
| Q11 | Harry Potter 6, Les Misérables 5, Astérix 4, Dune 4, Le Petit Prince 3 |
| Q13 | Roman 14, Jeunesse 13, Classique 10, Fantasy 9, Bande dessinée 4, Science-fiction 4, Romance 0 |
| Q14 | 4 transferts, un dans chaque état |
| Q15 | La Peste et Notre-Dame de Paris |

**4. Tester que les contraintes bloquent bien les erreurs** (chaque commande doit afficher une erreur) :

```sql
-- Code-barres déjà utilisé (contrainte UNIQUE)
INSERT INTO exemplaire (id_edition, id_agence, code_barres, date_acquisition)
VALUES (1, 1, 'CB-0001', '2026-12-01');

-- Exemplaire qui n'existe pas (clé étrangère)
INSERT INTO emprunt (id_exemplaire, id_adherent, id_employe_pret, date_emprunt, date_butoire)
VALUES (999, 1, 2, '2026-12-01 10:00:00', '2026-12-22 10:00:00');

-- Quota à 0 (contrainte CHECK)
UPDATE categorie_adherent SET quota_emprunts = 0 WHERE id_categorie_adherent = 1;
```

---

## 🧠 Choix et hypothèses

- **Durée de prêt :** elle dépend de la catégorie de l'adhérent (Enfant 14 jours, Adulte 21 jours, Étudiant 21 jours). L'échéance = date d'emprunt + cette durée.
- **Emprunt en cours :** un emprunt dont `date_retour` est vide (`NULL`).
- **Retard et pénalité :** il y a retard quand le retour a lieu après l'échéance. La pénalité est de **0,20 € par jour**, avec les jours calculés comme la différence entre la date de retour et la date d'échéance. Il y a au maximum **une pénalité par emprunt** (contrainte `UNIQUE`).
- **Statut d'un exemplaire :** `disponible`, `emprunte`, `en_maintenance` ou `en_transfert`. Dans les données, il est cohérent avec les emprunts : les 5 exemplaires « empruntés » sont ceux des 5 emprunts en cours.
- **Agence d'un exemplaire (Q8) :** c'est celle écrite dans la table `exemplaire`. Un exemplaire en transfert reste compté dans son agence de départ jusqu'à son arrivée.
- **File de réservation :** seules les réservations « en attente » comptent. Les réservations annulées, expirées ou honorées sont ignorées. À date et heure égales, c'est l'identifiant qui départage.
- **Q15 :** on utilise `NOT EXISTS`. Un simple `LEFT JOIN` ferait apparaître à tort une œuvre dont seulement certains exemplaires ont été empruntés (comme *Le Petit Prince*).
- **Q11 :** à nombre d'emprunts égal, les œuvres sont classées par ordre alphabétique.

---

## ✂️ Fonctionnalités simplifiées

- **Règles de prêt :** le quota d'emprunts, « un seul emprunt actif par exemplaire » et le statut de l'exemplaire sont respectés **par les données de test**, mais ne sont pas imposés par la base (pas de transaction ni de trigger).
- **Renouvellements :** le nombre maximum est stocké dans `categorie_adherent`, mais les renouvellements ne sont pas suivis.
- **Réservations :** on affiche la file d'attente, mais l'attribution d'un exemplaire n'est pas automatique.
- **Pénalités :** le montant est calculé en jours entiers avec un tarif unique, et il est inséré à la main dans les données.
- **Transferts :** l'agence de l'exemplaire n'est pas mise à jour automatiquement à l'arrivée du transfert.

---

## ⚠️ Limites connues

- Les données sont des **données de test** : elles servent uniquement à vérifier les requêtes.
- « Emprunt en cours » veut dire « pas encore rendu », pas « en retard aujourd'hui » : les requêtes n'utilisent pas la date du jour.
- Pour Q11, *Le Petit Prince* et *Le Seigneur des anneaux* ont chacun 3 emprunts. Le Petit Prince est 5ᵉ grâce à l'ordre alphabétique.
- Ce rendu ne contient pas de transactions (`COMMIT` / `ROLLBACK`), de rôles MySQL (`GRANT` / `REVOKE`) ni de sauvegarde et restauration (`mysqldump`).

---

## 📁 Les fichiers .sql du projet

```
Mediatheque_plus/
├── 01_structure.sql     # création de la base, des tables, des contraintes et des index
├── 02_donnees.sql       # jeu de données fictives
├── 03_requetes.sql      # les 15 requêtes (Q1 à Q15)
```

---

## 📖 Notions utilisées

- Clés primaires et étrangères, tables de liaison pour les relations plusieurs-à-plusieurs (`ecrire`, `classer`)
- Contraintes `NOT NULL`, `UNIQUE`, `CHECK`, `DEFAULT`, et `ON DELETE`
- Index sur les colonnes les plus utilisées
- `JOIN` et `LEFT JOIN` (jusqu'à 6 tables)
- `GROUP BY` avec `COUNT`
- Sous-requête avec `NOT EXISTS`
- `ORDER BY` sur plusieurs critères, et `LIMIT`

---

## 🗃️ Données

Toutes les données sont des données de test créées pour le projet. Les titres d'œuvres et les noms d'auteurs sont des classiques de la littérature. Les adresses, numéros de téléphone et e-mails des adhérents et des employés sont inventés (domaines `example.test` et `mediatheque.test`).

---

## ✍️ Auteur

**Marylou DUMAS** : B2, EPSI Montpellier
