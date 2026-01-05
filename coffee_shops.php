<?php
include 'config.php';

try {
    // Fetch all coffee shops
    $stmt = $pdo->query("SELECT * FROM coffee_shops");
    $shops = $stmt->fetchAll(PDO::FETCH_ASSOC);

    foreach ($shops as &$shop) {
        // Fetch menu items for each shop
        $stmtMenu = $pdo->prepare("SELECT * FROM menu_items WHERE shop_id = ?");
        $stmtMenu->execute([$shop['id']]);
        $shop['menu'] = $stmtMenu->fetchAll(PDO::FETCH_ASSOC);
    }

    echo json_encode($shops);

} catch (Exception $e) {
    echo json_encode(["error" => $e->getMessage()]);
}
?>
