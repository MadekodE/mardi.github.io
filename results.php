<?php
include 'includes_db.php';

$query = isset($_GET['query']) ? $conn->real_escape_string($_GET['query']) : '';
$page = isset($_GET['page']) ? max(1, intval($_GET['page'])) : 1;
$results_per_page = 5; // Seulement 5 résultats par page

// Calcul pour la pagination
$offset = ($page - 1) * $results_per_page;

// Requête avec pagination
$sql = "SELECT SQL_CALC_FOUND_ROWS id, titre, auteur, maison_edition 
        FROM livres 
        WHERE titre LIKE '%$query%' OR auteur LIKE '%$query%'
        LIMIT $offset, $results_per_page";

$result = $conn->query($sql);
$total_results = $conn->query("SELECT FOUND_ROWS()")->fetch_row()[0];
$total_pages = ceil($total_results / $results_per_page);
?>

<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Résultats de Recherche</title>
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
    <section class="wishlist-header">
        <h2>Résultats pour : "<?php echo htmlspecialchars($query); ?>"</h2>
        <p style="text-align: center; color: #27ae60;">
            ♻️ Page <?php echo $page; ?> sur <?php echo $total_pages; ?> - 
            <?php echo $total_results; ?> livre(s) trouvé(s)
        </p>
    </section>

    <?php if ($result->num_rows > 0): ?>
        <div class="book-grid">
            <?php while($row = $result->fetch_assoc()): ?>
                <div class="book-card">
                    <h3><?php echo htmlspecialchars($row['titre']); ?></h3>
                    <p class="author"><?php echo htmlspecialchars($row['auteur']); ?></p>
                    <a href="details.php?id=<?php echo $row['id']; ?>" class="btn btn-success">Voir détails</a>
                </div>
            <?php endwhile; ?>
        </div>

        <!-- Navigation entre pages -->
        <div style="text-align: center; margin: 2rem 0;">
            <?php if ($page > 1): ?>
                <a href="results.php?query=<?php echo urlencode($query); ?>&page=<?php echo $page - 1; ?>" class="btn">
                    ← Page précédente
                </a>
            <?php endif; ?>
            
            <?php if ($page < $total_pages): ?>
                <a href="results.php?query=<?php echo urlencode($query); ?>&page=<?php echo $page + 1; ?>" class="btn">
                    Page suivante →
                </a>
            <?php endif; ?>
        </div>

    <?php else: ?>
        <div class="empty-state">
            <h3>Aucun livre trouvé.</h3>
            <p>Essayez une autre recherche.</p>
            <a href="index.html" class="btn">Retour à l'accueil</a>
        </div>
    <?php endif; ?>
</main>

<footer>
    <p>&copy; 2025 Bibliothèque en Ligne - Version éco-conçue</p>
</footer>
</body>
</html>