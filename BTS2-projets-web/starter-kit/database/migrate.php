<?php
// BACKSTAGE : exécute les migrations SQL dans l'ordre (sans le client mysql).
// Usage, dans database/ : php migrate.php
// ATTENTION : la base "backstage" est supprimée puis recréée à chaque lancement.

$host = '127.0.0.1';
$user = 'root';     
$pass = 'root';         

$pdo = new PDO("mysql:host=$host;charset=utf8mb4", $user, $pass, [
    PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION,
]);

function runSqlFile(PDO $pdo, string $path): void
{
    if (!is_file($path)) {
        throw new RuntimeException("Fichier introuvable : $path");
    }

    $delimiter = ';';
    $buffer = '';

    foreach (file($path) as $line) {
        $trim = trim($line);

        if ($trim === '' || str_starts_with($trim, '--')) {
            continue;
        }

        if (stripos($trim, 'DELIMITER ') === 0) {
            $delimiter = trim(substr($trim, 10));
            continue;
        }

        $buffer .= $line;

        if (str_ends_with(rtrim($buffer), $delimiter)) {
            $sql = substr(rtrim($buffer), 0, -strlen($delimiter));
            $pdo->exec($sql);
            $buffer = '';
        }
    }
}

try {
    $pdo->exec('DROP DATABASE IF EXISTS backstage');
    $pdo->exec('CREATE DATABASE backstage CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci');
    $pdo->exec('USE backstage');

    runSqlFile($pdo, __DIR__ . '/migrations/001_schema.sql');
    echo "001_schema.sql : OK\n";

    runSqlFile($pdo, __DIR__ . '/migrations/002_sql_avance.sql');
    echo "002_sql_avance.sql : OK\n";

    echo "Base backstage prête.\n";
} catch (Throwable $e) {
    fwrite(STDERR, 'Erreur : ' . $e->getMessage() . "\n");
    exit(1);
}