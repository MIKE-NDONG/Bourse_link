BOURSELINK — VERSION PHP / MYSQL
================================

Fonctionnalités
- Inscription et connexion avec mot de passe haché (password_hash / password_verify).
- Formulaire de connexion / création de compte avec bascule animée.
- Consultation des bourses, fiches détaillées et diplômes requis réservées aux utilisateurs connectés.
- Gestion des diplômes dans l'espace personnel.
- Candidature possible uniquement si au moins un diplôme enregistré correspond à un diplôme exigé par la bourse. Le contrôle est effectué côté serveur au moment de la candidature.
- Protection contre les candidatures en double (contrainte UNIQUE en base).
- Espace personnel affichant les diplômes et les bourses postulées.
- Déconnexion par formulaire POST.
- Formulaire de contact enregistré en base de données.
- Charte graphique BourseLink conservée (bleu marine, turquoise, cyan) avec animations d'apparition, survol et titre lettre par lettre.

INSTALLATION AVEC LARAGON / XAMPP
1. Copiez le dossier BourseLink-PHP dans C:\\laragon\\www\\ ou C:\\xampp\\htdocs\\.
2. Démarrez Apache et MySQL.
3. Ouvrez phpMyAdmin, importez le fichier database.sql. Il crée la base bourselink et les tables avec quelques bourses de démonstration.
4. Ouvrez config.php et adaptez DB_HOST, DB_NAME, DB_USER, DB_PASS si nécessaire.
5. Adaptez BASE_URL au nom exact du dossier. Exemple : '/BourseLink-PHP'. Si le dossier est placé à la racine du serveur, mettez ''.
6. Vérifiez que les extensions PHP PDO et pdo_mysql sont activées.
7. Ouvrez http://localhost/BourseLink-PHP/ dans le navigateur.

TEST DU PARCOURS
1. Créez un compte.
2. Dans « Mon espace », cliquez sur « Gérer mes diplômes » et ajoutez par exemple « Baccalauréat ».
3. Ouvrez « Explorer les bourses ». Les fiches sont accessibles après connexion.
4. Une bourse dont la liste des diplômes requis contient au moins un diplôme de votre profil permet de postuler. Sinon, le site bloque la candidature et explique ce qui manque.
5. Après candidature, retrouvez-la dans « Mon espace ».
6. Testez le formulaire « Nous contacter » et la déconnexion.

RÈGLE D'ÉLIGIBILITÉ
Le prototype applique exactement la règle suivante : l'utilisateur peut postuler si AU MOINS UN diplôme de son profil correspond à AU MOINS UN diplôme de la liste exigée pour cette bourse. Cela ne remplace pas les autres critères éventuels d'un organisme financeur.

À SAVOIR
- Les bourses et leurs critères dans database.sql sont des données fictives de démonstration. Remplacez-les par des offres réelles et vérifiées avant mise en production.
- Les images et la police Montserrat sont chargées depuis Unsplash et Google Fonts : une connexion internet est nécessaire pour les afficher.
- Ce projet est un socle pédagogique. Avant une mise en production : HTTPS obligatoire, politique de confidentialité, limitation des tentatives de connexion, validation renforcée des pièces justificatives, journalisation et procédure de récupération de compte.
