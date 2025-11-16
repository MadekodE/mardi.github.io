<?php
include 'includes_db.php';

$id_livre = isset($_GET['id']) ? intval($_GET['id']) : 0;
$id_lecteur = 1; // utilisateur fictif

// Création utilisateur si nécessaire
$check_user = $conn->query("SELECT * FROM lecteurs WHERE id=$id_lecteur");
if($check_user->num_rows == 0){
    $conn->query("INSERT INTO lecteurs (id, nom, prenom, email) VALUES ($id_lecteur,'Utilisateur','Test','test@example.com')");
}

// Récupérer le livre
$sql = "SELECT * FROM livres WHERE id = $id_livre";
$result = $conn->query($sql);
$book = $result->fetch_assoc();

// Gestion message
$message = "";
if(isset($_POST['add_to_list'])){
    $check = $conn->query("SELECT * FROM liste_lecture WHERE id_lecteur=$id_lecteur AND id_livre=$id_livre");
    if($check->num_rows == 0){
        $conn->query("INSERT INTO liste_lecture (id_lecteur, id_livre, date_emprunt) VALUES ($id_lecteur, $id_livre, CURDATE())");
        $message = "✅ Votre livre a été ajouté avec succès à votre liste de lecture !";
    } else {
        $message = "⚠️ Ce livre est déjà dans votre liste de lecture.";
    }
}
?>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Détails du Livre - <?php echo htmlspecialchars($book['titre'] ?? 'Livre'); ?></title>
    <link rel="stylesheet" href="css_style.css">
</head>
<body>
<header>
    <nav>
        <div class="logo">📚 MaBibliothèque <span class="eco-badge">ÉCO</span></div>
        <ul>
            <li><a href="index.html">Accueil</a></li>
            <li><a href="wishlist.php">Ma Liste</a></li>
        </ul>
    </nav>
</header>

<main>
    <?php if($message != ""): ?>
        <div id="message"><p><?php echo $message; ?></p></div>
    <?php endif; ?>

    <?php if($book): ?>
        <div class="book-details">
            <h2><?php echo htmlspecialchars($book['titre']); ?></h2>
            <div class="book-info">
                <p><strong>Auteur :</strong> <?php echo htmlspecialchars($book['auteur']); ?></p>
                <p><strong>Maison d'édition :</strong> <?php echo htmlspecialchars($book['maison_edition']); ?></p>
                <p><strong>Exemplaires disponibles :</strong> <?php echo htmlspecialchars($book['nombre_exemplaire']); ?></p>
                <p><strong>Description :</strong><br><?php echo nl2br(htmlspecialchars($book['description'])); ?></p>
            </div>
            <form method="POST">
                <button type="submit" name="add_to_list" class="btn btn-success">
                    📖 Ajouter à ma liste de lecture
                </button>
            </form>
            <a href="index.html" class="btn" style="margin-top: 1rem;">← Retour à l'accueil</a>
        </div>
    <?php else: ?>
        <div class="empty-state">
            <h3>Livre introuvable</h3>
            <p>Le livre que vous recherchez n'existe pas ou a été supprimé.</p>
            <a href="index.html" class="btn">Retour à l'accueil</a>
        </div>
    <?php endif; ?>
</main>

<footer>
    <p>&copy; 2024 Bibliothèque en Ligne. Tous droits réservés.</p>
</footer>
</body>
</html>