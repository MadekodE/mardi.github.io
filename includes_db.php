<?php
// Paramètres de connexion
$host = "localhost";         // Serveur MySQL
$port = 3307;                // Port personnalisé
$user = "root";              // Nom d'utilisateur (XAMPP par défaut)
$password = "";              // Mot de passe (vide par défaut sur XAMPP)
$database = "semaine6_db";   // Nom de ta base de données

// Création de la connexion
$conn = new mysqli($host, $user, $password, $database, $port);

// Vérification de la connexion
if ($conn->connect_error) {
    die("Connexion échouée : " . $conn->connect_error);
}
// echo "Connexion réussie !"; // Décommenter pour tester la connexion
?>
