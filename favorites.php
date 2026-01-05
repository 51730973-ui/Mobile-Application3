<?php
include 'config.php';

$method = $_SERVER['REQUEST_METHOD'];

if ($method == 'POST') {
    // Add a favorite
    $data = json_decode(file_get_contents("php://input"), true);
    $user_id = $data['user_id'];
    $shop_id = $data['shop_id'];

    try {
        $stmt = $pdo->prepare("INSERT INTO favorites (user_id, shop_id) VALUES (?, ?)");
        $stmt->execute([$user_id, $shop_id]);
        echo json_encode(["success" => true]);
    } catch (Exception $e) {
        echo json_encode(["error" => $e->getMessage()]);
    }

} else if ($method == 'DELETE') {
    // Remove a favorite
    $data = json_decode(file_get_contents("php://input"), true);
    $user_id = $data['user_id'];
    $shop_id = $data['shop_id'];

    try {
        $stmt = $pdo->prepare("DELETE FROM favorites WHERE user_id = ? AND shop_id = ?");
        $stmt->execute([$user_id, $shop_id]);
        echo json_encode(["success" => true]);
    } catch (Exception $e) {
        echo json_encode(["error" => $e->getMessage()]);
    }

} else if ($method == 'GET') {
    // Get all favorites for a user
    $user_id = $_GET['user_id'] ?? '';

    try {
        $stmt = $pdo->prepare("SELECT shop_id FROM favorites WHERE user_id = ?");
        $stmt->execute([$user_id]);
        $favorites = $stmt->fetchAll(PDO::FETCH_COLUMN);
        echo json_encode($favorites);
    } catch (Exception $e) {
        echo json_encode(["error" => $e->getMessage()]);
    }
}
?>
