<?php
include 'includes_db.php';

$id_lecteur = 1; // utilisateur fictif

// Créer l'utilisateur si nécessaire
$check_user = $conn->query("SELECT * FROM lecteurs WHERE id = $id_lecteur");
if($check_user->num_rows == 0){
    $conn->query("INSERT INTO lecteurs (id, nom, prenom, email) VALUES ($id_lecteur,'Utilisateur','Test','test@example.com')");
}

// Message
$message = "";

// Ajouter un livre (depuis details.php)
if (isset($_POST['id_livre'])) {
    $id_livre = intval($_POST['id_livre']);
    $check = $conn->query("SELECT * FROM liste_lecture WHERE id_lecteur=$id_lecteur AND id_livre=$id_livre");
    if($check->num_rows==0){
        $conn->query("INSERT INTO liste_lecture (id_lecteur,id_livre) VALUES ($id_lecteur,$id_livre)");
        $message = "Votre livre a été ajouté avec succès !";
    }
}

// Supprimer un livre
if (isset($_POST['remove_id'])) {
    $remove_id = intval($_POST['remove_id']);
    $conn->query("DELETE FROM liste_lecture WHERE id_lecteur=$id_lecteur AND id_livre=$remove_id");
    $message = "Votre livre a été supprimé de la liste.";
}

// Récupérer tous les livres
$sql = "SELECT l.* FROM livres l 
        INNER JOIN liste_lecture ll ON l.id=ll.id_livre 
        WHERE ll.id_lecteur=$id_lecteur";
$result = $conn->query($sql);
?>

<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Ma Liste de Lecture</title>
    <link rel="stylesheet" href="css_style.css">
</head>
<body>
<header>
    <nav>
        <div class="logo">📚 MaBibliothèque <span class="eco-badge">ÉCO</span></div>
        <ul>
            <li><a href="index.html">Accueil</a></li>
            <li><a href="wishlist.php" class="active">Ma Liste</a></li>
        </ul>
    </nav>
</header>

<main>
    <section class="wishlist-header">
        <h2>Ma Liste de Lecture</h2>
    </section>

    <?php if($message!=""): ?>
        <div id="message"><p><?php echo $message; ?></p></div>
    <?php endif; ?>

    <?php if($result->num_rows>0): ?>
        <div class="book-grid">
            <?php while($row=$result->fetch_assoc()): ?>
                <div class="book-card">
                    <h3><?php echo htmlspecialchars($row['titre']); ?></h3>
                    <p class="author"><?php echo htmlspecialchars($row['auteur']); ?></p>
                    <form method="POST">
                        <input type="hidden" name="remove_id" value="<?php echo $row['id']; ?>">
                        <button type="submit" class="btn btn-danger">Retirer</button>
                    </form>
                    <a href="details.php?id=<?php echo $row['id']; ?>" class="btn btn-success" style="margin-top:5px;">Voir détails</a>
                </div>
            <?php endwhile; ?>
        </div>
    <?php else: ?>
        <div class="empty-state">
            <h3>Votre liste de lecture est vide.</h3>
            <p>Ajoutez des livres depuis la page de détails ou de recherche.</p>
        </div>
    <?php endif; ?>
</main>

<footer>
    <p>&copy; 2024 Bibliothèque en Ligne. Tous droits réservés.</p>
</footer>
</body>
</html>
