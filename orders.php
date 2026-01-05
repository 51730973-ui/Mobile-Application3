<?php
include 'config.php';

$method = $_SERVER['REQUEST_METHOD'];

if ($method == 'POST') {
    // Create a new order
    $data = json_decode(file_get_contents("php://input"), true);
    $shop_id = $data['shop_id'];
    $total = $data['total'];
    $items = $data['items']; // array of {menuItemId, quantity, price}

    try {
        $pdo->beginTransaction();

        // Insert order
        $stmt = $pdo->prepare("INSERT INTO orders (shop_id, total) VALUES (?, ?)");
        $stmt->execute([$shop_id, $total]);
        $order_id = $pdo->lastInsertId();

        // Insert order items
        $stmtItem = $pdo->prepare("INSERT INTO order_items (order_id, menu_item_id, quantity, price) VALUES (?, ?, ?, ?)");
        foreach ($items as $item) {
            $stmtItem->execute([$order_id, $item['menuItemId'], $item['quantity'], $item['price']]);
        }

        $pdo->commit();
        echo json_encode(["success" => true, "order_id" => $order_id]);

    } catch (Exception $e) {
        $pdo->rollBack();
        echo json_encode(["error" => $e->getMessage()]);
    }

} else if ($method == 'GET') {
    // Get all orders (you can filter by shop or user later)
    try {
        $stmt = $pdo->query("SELECT * FROM orders ORDER BY order_date DESC");
        $orders = $stmt->fetchAll(PDO::FETCH_ASSOC);

        foreach ($orders as &$order) {
            $stmtItems = $pdo->prepare("SELECT * FROM order_items WHERE order_id = ?");
            $stmtItems->execute([$order['id']]);
            $order['items'] = $stmtItems->fetchAll(PDO::FETCH_ASSOC);
        }

        echo json_encode($orders);

    } catch (Exception $e) {
        echo json_encode(["error" => $e->getMessage()]);
    }
}
?>
