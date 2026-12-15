<?php
// Les informations de connexion
$host = 'mysql';        // le nom de la boîte MySQL (et pas "localhost" !)
$db   = 'sprint4_db';
$user = 'student';
$pass = 'student';

try {
    // On se connecte à la base avec PDO
    $pdo = new PDO("mysql:host=$host;dbname=$db;charset=utf8mb4", $user, $pass);
    echo "<h1>✅ Connexion réussie !</h1>";

    // On lit tous les utilisateurs et on les affiche
    $users = $pdo->query("SELECT * FROM users")->fetchAll();
    foreach ($users as $u) {
        echo $u['nom'] . " - " . $u['email'] . "<br>";
    }
} catch (PDOException $e) {
    echo "❌ Erreur : " . $e->getMessage();
}
