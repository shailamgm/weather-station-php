<?php
declare(strict_types=1);

// get connection data from docker
$host = getenv('DB_HOST') ?: 'db';
$port = getenv('DB_PORT') ?: '3306';
$dbname = getenv('DB_NAME') ?: 'weather_station';
$username = getenv('DB_USER') ?: 'weather_user';
$password = getenv('DB_PASSWORD') ?: 'weather_pass';

// create the connection dsn
$dsn = "mysql:host={$host};port={$port};dbname={$dbname};charset=utf8mb4";

// pdo configuration
$options = [
    PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION,
    PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC,
    PDO::ATTR_EMULATE_PREPARES => false,
];

try {

    $pdo = new PDO(
        $dsn,
        $username,
        $password,
        $options
    );

} catch (PDOException $exception) {
    throw new RuntimeException(
        "No s'ha pogut connectar a la base de dades. Comproveu Docker i MySQL.",
        0,
        $exception
    );

}

// return the connection
return $pdo;
