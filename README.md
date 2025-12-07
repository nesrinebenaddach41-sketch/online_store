# 🛒 Online Store – SQL Database Project

Ce projet illustre la création et la gestion d'une base de données simple pour une boutique en ligne.  
L’objectif est de manipuler une base relationnelle en utilisant SQL : création de tables, contraintes, insertion de données, vues, mises à jour et suppressions.

## 📌 Contenu du projet
Le fichier `online_store_activity.sql` contient l’implémentation complète des étapes suivantes :

---

## 🧱 1. Création de la Base de Données
Création de la base **OnlineStore** et sélection automatique pour l’usage.

---

## 👤 2. Table Client
Table **Client** avec clés primaires et contraintes :

- `client_id` : clé primaire auto-incrémentée  
- `name`, `street`, `city`, `postal_code`, `country` : champs obligatoires (NOT NULL)

---

## 📦 3. Table Products  
Table **Products** avec contraintes supplémentaires :

- `product_id` : clé primaire auto-incrémentée  
- `product_name`, `product_category` : NOT NULL  
- `product_price` : CHECK (`product_price > 0`)

---

## 🧾 4. Table Sales  
Table **Sales** contenant les transactions :

- `transaction_id` : clé primaire auto-incrémentée  
- `customer_id` : clé étrangère vers Client  
- `product_id` : clé étrangère vers Products  
- `quantity` : valeur positive, par défaut 1  
- `transaction_date` : date courante par défaut

---

## ✏️ 5. Alter Table  
Ajout des contraintes NOT NULL sur `product_name` et `product_category`.

---

## 🧪 6. Insertion des Données  
Insertion des clients, produits et 20 transactions réelles.

---

## 👁️ 7. Vue : Transactions avec quantité = 1  
Création de `Transactions_Qty_1` listant toutes les ventes où `quantity = 1`.

---

## 🔄 8. Mise à jour des quantités  
Toutes les quantités égales à 1 sont mises à jour à **10**.

---

## 👁️ 9. Vue : Transactions avec quantité = 10  
Création de la vue `Transactions_Qty_10`.

---

## 🗑️ 10. Suppression d'une Transaction  
Suppression d’une transaction grâce à son `transaction_id`.

---

## 🧹 11. Vidage de la Table Sales  
Commande `TRUNCATE TABLE sales` pour vider la table entièrement.

---

## 📁 Structure du Dépôt

```

├── online_store_activity.sql    # Le script SQL complet de l’exercice
└── README.md                    # Documentation Github (ce fichier)

```

---

## ▶️ Comment exécuter le script

1. Ouvrir SQL Server / MySQL / MariaDB selon ton SGBD  
2. Copier/coller le contenu de `online_store_activity.sql`  
3. Exécuter l’ensemble du script étape par étape  
4. Vérifier les tables, vues et mises à jour

---

## 📚 Objectifs Pédagogiques

- Concevoir une base SQL structurée
- Manipuler clés primaire / étrangère
- Appliquer des contraintes (NOT NULL, CHECK)
- Mettre à jour et supprimer des données
- Créer et utiliser des vues
- Comprendre TRUNCATE vs DELETE

---

## ✨ Auteur

Projet réalisé dans le cadre d'un exercice SQL — 2025.

```


