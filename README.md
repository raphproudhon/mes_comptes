# Mes comptes

Web app personnelle pour suivre ses comptes, ses dépenses et ses budgets.

Un seul fichier HTML, sans dépendance ni serveur : **les données restent dans le navigateur** (`localStorage`) et ne sont envoyées nulle part.

## Fonctionnalités

- **Tableau de bord** : solde total, revenus, dépenses et épargne du mois, comparaison au mois précédent, graphique sur 12 mois, dépenses par catégorie.
- **Opérations** : dépenses, revenus, virements entre comptes ; recherche et filtres ; catégorie reprise automatiquement d'après le libellé.
- **Budgets** : plafond mensuel par catégorie avec suivi du dépassement.
- **Comptes multiples** : courant, épargne, espèces, carte, investissement.
- **Import de relevés bancaires CSV** (séparateur `;` ou `,`, montant ou débit/crédit, dates JJ/MM/AAAA ou AAAA-MM-JJ), doublons ignorés.
- **Sauvegarde / restauration JSON**, export CSV, thème clair/sombre.

## Utilisation

- En local : ouvrir `index.html` dans un navigateur.
- En ligne : *Settings → Pages → Deploy from a branch → `main` / root*.

Les données étant propres à chaque navigateur, exporter une sauvegarde depuis **Réglages** pour passer d'un appareil à l'autre.

## Structure

```
index.html   l'application (HTML, CSS et JS)
fonts/       polices Inter et Space Grotesk, servies localement
robots.txt   exclut le site des moteurs de recherche
```
