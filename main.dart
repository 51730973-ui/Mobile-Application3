import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

const String baseURL = 'http://drjihad.atwebpages.com/getCoffees.php';
void main() {
  runApp(const CoffeeShopApp());
}

class CoffeeShopApp extends StatelessWidget {
  const CoffeeShopApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Coffee Shops',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.brown,
        scaffoldBackgroundColor: const Color(0xFFF5F5F5),
        appBarTheme: const AppBarTheme(
          elevation: 0,
          backgroundColor: Color(0xFF6F4E37),
        ),
      ),
      home: const HomeScreen(),
    );
  }
}

class CoffeeShop {
  final String id;
  final String name;
  final String address;
  final String image;
  final double rating;
  final String description;
  final List<MenuItem> menu;
  final String hours;

  CoffeeShop({
    required this.id,
    required this.name,
    required this.address,
    required this.image,
    required this.rating,
    required this.description,
    required this.menu,
    required this.hours,
  });
}

class MenuItem {
  final String id;
  final String name;
  final double price;
  final String category;

  MenuItem({
    required this.id,
    required this.name,
    required this.price,
    required this.category,
  });
}

class CartItem {
  final MenuItem menuItem;
  final String shopName;
  int quantity;

  CartItem({
    required this.menuItem,
    required this.shopName,
    this.quantity = 1,
  });

  Map<String, dynamic> toJson() => {
    'menuItemId': menuItem.id,
    'menuItemName': menuItem.name,
    'price': menuItem.price,
    'category': menuItem.category,
    'shopName': shopName,
    'quantity': quantity,
  };

  factory CartItem.fromJson(Map<String, dynamic> json) {
    return CartItem(
      menuItem: MenuItem(
        id: json['menuItemId'],
        name: json['menuItemName'],
        price: json['price'],
        category: json['category'],
      ),
      shopName: json['shopName'],
      quantity: json['quantity'],
    );
  }
}

class Order {
  final String id;
  final List<CartItem> items;
  final double total;
  final DateTime date;
  final String shopName;

  Order({
    required this.id,
    required this.items,
    required this.total,
    required this.date,
    required this.shopName,
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    'items': items.map((item) => item.toJson()).toList(),
    'total': total,
    'date': date.toIso8601String(),
    'shopName': shopName,
  };

  factory Order.fromJson(Map<String, dynamic> json) {
    return Order(
      id: json['id'],
      items: (json['items'] as List)
          .map((item) => CartItem.fromJson(item))
          .toList(),
      total: json['total'],
      date: DateTime.parse(json['date']),
      shopName: json['shopName'],
    );
  }
}

class CoffeeShopData {
  static List<CoffeeShop> getCoffeeShops() {
    return [
      CoffeeShop(
        id: '1',
        name: 'Brew Haven',
        address: '123 Main St, Downtown',
        image: '☕',
        rating: 4.8,
        description:
        'Artisan coffee roasted in-house. Cozy atmosphere with free WiFi.',
        hours: '7:00 AM - 8:00 PM',
        menu: [
          MenuItem(id: '1-1', name: 'Espresso', price: 3.50, category: 'Hot'),
          MenuItem(
              id: '1-2', name: 'Cappuccino', price: 4.50, category: 'Hot'),
          MenuItem(id: '1-3', name: 'Latte', price: 4.75, category: 'Hot'),
          MenuItem(
              id: '1-4', name: 'Iced Coffee', price: 4.00, category: 'Cold'),
          MenuItem(
              id: '1-5', name: 'Cold Brew', price: 4.50, category: 'Cold'),
          MenuItem(
              id: '1-6', name: 'Croissant', price: 3.50, category: 'Food'),
        ],
      ),
      CoffeeShop(
        id: '2',
        name: 'The Daily Grind',
        address: '456 Oak Avenue',
        image: '🏪',
        rating: 4.6,
        description:
        'Your neighborhood coffee spot. Fresh pastries baked daily.',
        hours: '6:00 AM - 7:00 PM',
        menu: [
          MenuItem(id: '2-1', name: 'Americano', price: 3.25, category: 'Hot'),
          MenuItem(id: '2-2', name: 'Mocha', price: 5.00, category: 'Hot'),
          MenuItem(
              id: '2-3', name: 'Macchiato', price: 4.25, category: 'Hot'),
          MenuItem(
              id: '2-4', name: 'Frappuccino', price: 5.50, category: 'Cold'),
          MenuItem(id: '2-5', name: 'Muffin', price: 3.00, category: 'Food'),
          MenuItem(id: '2-6', name: 'Bagel', price: 2.75, category: 'Food'),
        ],
      ),
      CoffeeShop(
        id: '3',
        name: 'Caffeine Corner',
        address: '789 Elm Street',
        image: '🎨',
        rating: 4.9,
        description:
        'Specialty coffee with local art. Perfect for remote work.',
        hours: '7:30 AM - 9:00 PM',
        menu: [
          MenuItem(
              id: '3-1', name: 'Flat White', price: 4.50, category: 'Hot'),
          MenuItem(id: '3-2', name: 'Cortado', price: 4.00, category: 'Hot'),
          MenuItem(id: '3-3', name: 'Pour Over', price: 5.00, category: 'Hot'),
          MenuItem(
              id: '3-4', name: 'Nitro Cold Brew', price: 5.50, category: 'Cold'),
          MenuItem(id: '3-5', name: 'Affogato', price: 6.00, category: 'Cold'),
          MenuItem(
              id: '3-6', name: 'Avocado Toast', price: 7.50, category: 'Food'),
        ],
      ),
      CoffeeShop(
        id: '4',
        name: 'Bean & Books',
        address: '321 Library Lane',
        image: '📚',
        rating: 4.7,
        description:
        'Coffee shop meets bookstore. Quiet reading nooks available.',
        hours: '8:00 AM - 10:00 PM',
        menu: [
          MenuItem(
              id: '4-1', name: 'House Blend', price: 3.00, category: 'Hot'),
          MenuItem(
              id: '4-2', name: 'Chai Latte', price: 4.75, category: 'Hot'),
          MenuItem(
              id: '4-3', name: 'Matcha Latte', price: 5.25, category: 'Hot'),
          MenuItem(
              id: '4-4', name: 'Iced Matcha', price: 5.50, category: 'Cold'),
          MenuItem(id: '4-5', name: 'Scone', price: 3.25, category: 'Food'),
          MenuItem(id: '4-6', name: 'Quiche', price: 6.00, category: 'Food'),
        ],
      ),
      CoffeeShop(
        id: '5',
        name: 'Roast & Toast',
        address: '555 Pine Road',
        image: '🔥',
        rating: 4.5,
        description:
        'Bold flavors and hearty breakfast. Family-friendly environment.',
        hours: '6:30 AM - 3:00 PM',
        menu: [
          MenuItem(
              id: '5-1', name: 'Dark Roast', price: 2.75, category: 'Hot'),
          MenuItem(
              id: '5-2', name: 'Turkish Coffee', price: 4.00, category: 'Hot'),
          MenuItem(
              id: '5-3', name: 'Irish Coffee', price: 6.50, category: 'Hot'),
          MenuItem(
              id: '5-4', name: 'Iced Latte', price: 4.75, category: 'Cold'),
          MenuItem(
              id: '5-5', name: 'Breakfast Sandwich', price: 6.50, category: 'Food'),
          MenuItem(id: '5-6', name: 'Pancakes', price: 7.00, category: 'Food'),
        ],
      ),
    ];
  }
}

class CartManager {
  static final CartManager _instance = CartManager._internal();
  factory CartManager() => _instance;
  CartManager._internal();

  final List<CartItem> _items = [];
  final List<Order> _orderHistory = [];

  List<CartItem> get items => List.unmodifiable(_items);
  List<Order> get orderHistory => List.unmodifiable(_orderHistory);

  int get itemCount => _items.fold(0, (sum, item) => sum + item.quantity);

  double get total =>
      _items.fold(0, (sum, item) => sum + (item.menuItem.price * item.quantity));

  void addItem(MenuItem menuItem, String shopName) {
    final existingIndex =
    _items.indexWhere((item) => item.menuItem.id == menuItem.id);
    if (existingIndex >= 0) {
      _items[existingIndex].quantity++;
    } else {
      _items.add(CartItem(menuItem: menuItem, shopName: shopName));
    }
    _saveCart();
  }

  void removeItem(String menuItemId) {
    _items.removeWhere((item) => item.menuItem.id == menuItemId);
    _saveCart();
  }

  void updateQuantity(String menuItemId, int quantity) {
    final index = _items.indexWhere((item) => item.menuItem.id == menuItemId);
    if (index >= 0) {
      if (quantity <= 0) {
        _items.removeAt(index);
      } else {
        _items[index].quantity = quantity;
      }
      _saveCart();
    }
  }

  void clearCart() {
    _items.clear();
    _saveCart();
  }

  Future<void> placeOrder() async {
    if (_items.isEmpty) return;

    final order = Order(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      items: List.from(_items),
      total: total,
      date: DateTime.now(),
      shopName: _items.first.shopName,
    );

    _orderHistory.insert(0, order);
    _items.clear();
    await _saveCart();
    await _saveOrderHistory();
  }

  Future<void> _saveCart() async {
    final prefs = await SharedPreferences.getInstance();
    final cartJson = _items.map((item) => item.toJson()).toList();
    await prefs.setString('cart', jsonEncode(cartJson));
  }

  Future<void> loadCart() async {
    final prefs = await SharedPreferences.getInstance();
    final cartString = prefs.getString('cart');
    if (cartString != null) {
      final List<dynamic> cartJson = jsonDecode(cartString);
      _items.clear();
      _items.addAll(cartJson.map((item) => CartItem.fromJson(item)));
    }
  }

  Future<void> _saveOrderHistory() async {
    final prefs = await SharedPreferences.getInstance();
    final ordersJson = _orderHistory.map((order) => order.toJson()).toList();
    await prefs.setString('orders', jsonEncode(ordersJson));
  }

  Future<void> loadOrderHistory() async {
    final prefs = await SharedPreferences.getInstance();
    final ordersString = prefs.getString('orders');
    if (ordersString != null) {
      final List<dynamic> ordersJson = jsonDecode(ordersString);
      _orderHistory.clear();
      _orderHistory.addAll(ordersJson.map((order) => Order.fromJson(order)));
    }
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<CoffeeShop> coffeeShops = CoffeeShopData.getCoffeeShops();
  List<CoffeeShop> filteredShops = [];
  Set<String> favorites = {};
  String searchQuery = '';
  final CartManager cartManager = CartManager();

  @override
  void initState() {
    super.initState();
    filteredShops = coffeeShops;
    _loadFavorites();
    cartManager.loadCart();
    cartManager.loadOrderHistory();
  }

  Future<void> _loadFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    final favList = prefs.getStringList('favorites') ?? [];
    setState(() {
      favorites = favList.toSet();
    });
  }

  Future<void> _toggleFavorite(String id) async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      if (favorites.contains(id)) {
        favorites.remove(id);
      } else {
        favorites.add(id);
      }
    });
    await prefs.setStringList('favorites', favorites.toList());
  }

  void _filterShops(String query) {
    setState(() {
      searchQuery = query;
      if (query.isEmpty) {
        filteredShops = coffeeShops;
      } else {
        filteredShops = coffeeShops
            .where((shop) =>
        shop.name.toLowerCase().contains(query.toLowerCase()) ||
            shop.address.toLowerCase().contains(query.toLowerCase()))
            .toList();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Coffee Shops',
            style: TextStyle(fontWeight: FontWeight.bold)),
        actions: [
          IconButton(
            icon: const Icon(Icons.favorite),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => FavoritesScreen(
                    favorites: coffeeShops
                        .where((shop) => favorites.contains(shop.id))
                        .toList(),
                    onToggleFavorite: _toggleFavorite,
                    favoriteIds: favorites,
                  ),
                ),
              );
            },
          ),
          Stack(
            children: [
              IconButton(
                icon: const Icon(Icons.shopping_cart),
                onPressed: () async {
                  await Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const CartScreen(),
                    ),
                  );
                  setState(() {});
                },
              ),
              if (cartManager.itemCount > 0)
                Positioned(
                  right: 8,
                  top: 8,
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: const BoxDecoration(
                      color: Colors.red,
                      shape: BoxShape.circle,
                    ),
                    constraints: const BoxConstraints(
                      minWidth: 16,
                      minHeight: 16,
                    ),
                    child: Text(
                      '${cartManager.itemCount}',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
            ],
          ),
          IconButton(
            icon: const Icon(Icons.history),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const OrderHistoryScreen(),
                ),
              );
            },
          ),
        ],
      ),
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            color: Colors.white,
            child: TextField(
              onChanged: _filterShops,
              decoration: InputDecoration(
                hintText: 'Search coffee shops...',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  borderSide: BorderSide.none,
                ),
                filled: true,
                fillColor: Colors.grey[100],
              ),
            ),
          ),
          Expanded(
            child: filteredShops.isEmpty
                ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.search_off,
                      size: 64, color: Colors.grey[400]),
                  const SizedBox(height: 16),
                  Text(
                    'No coffee shops found',
                    style:
                    TextStyle(fontSize: 18, color: Colors.grey[600]),
                  ),
                ],
              ),
            )
                : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: filteredShops.length,
              itemBuilder: (context, index) {
                final shop = filteredShops[index];
                final isFavorite = favorites.contains(shop.id);
                return CoffeeShopCard(
                  shop: shop,
                  isFavorite: isFavorite,
                  onFavoriteToggle: () => _toggleFavorite(shop.id),
                  onUpdate: () => setState(() {}),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class CoffeeShopCard extends StatelessWidget {
  final CoffeeShop shop;
  final bool isFavorite;
  final VoidCallback onFavoriteToggle;
  final VoidCallback onUpdate;

  const CoffeeShopCard({
    super.key,
    required this.shop,
    required this.isFavorite,
    required this.onFavoriteToggle,
    required this.onUpdate,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: InkWell(
        onTap: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => ShopDetailScreen(shop: shop),
            ),
          );
          onUpdate();
        },
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  color: Colors.brown[100],
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Center(
                  child: Text(
                    shop.image,
                    style: const TextStyle(fontSize: 40),
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      shop.name,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      shop.address,
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey[600],
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        const Icon(Icons.star, color: Colors.amber, size: 18),
                        const SizedBox(width: 4),
                        Text(
                          shop.rating.toString(),
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              IconButton(
                icon: Icon(
                  isFavorite ? Icons.favorite : Icons.favorite_border,
                  color: isFavorite ? Colors.red : Colors.grey,
                ),
                onPressed: onFavoriteToggle,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class ShopDetailScreen extends StatefulWidget {
  final CoffeeShop shop;

  const ShopDetailScreen({super.key, required this.shop});

  @override
  State<ShopDetailScreen> createState() => _ShopDetailScreenState();
}

class _ShopDetailScreenState extends State<ShopDetailScreen> {
  final CartManager cartManager = CartManager();

  void _addToCart(MenuItem item) {
    cartManager.addItem(item, widget.shop.name);
    setState(() {});
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${item.name} added to cart'),
        duration: const Duration(seconds: 1),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final categories =
    widget.shop.menu.map((item) => item.category).toSet().toList();

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.shop.name),
        actions: [
          Stack(
            children: [
              IconButton(
                icon: const Icon(Icons.shopping_cart),
                onPressed: () async {
                  await Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const CartScreen(),
                    ),
                  );
                  setState(() {});
                },
              ),
              if (cartManager.itemCount > 0)
                Positioned(
                  right: 8,
                  top: 8,
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: const BoxDecoration(
                      color: Colors.red,
                      shape: BoxShape.circle,
                    ),
                    constraints: const BoxConstraints(
                      minWidth: 16,
                      minHeight: 16,
                    ),
                    child: Text(
                      '${cartManager.itemCount}',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              height: 200,
              color: Colors.brown[100],
              child: Center(
                child: Text(
                  widget.shop.image,
                  style: const TextStyle(fontSize: 100),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          widget.shop.name,
                          style: const TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          color: Colors.amber,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Row(
                          children: [
                            const Icon(Icons.star, size: 18),
                            const SizedBox(width: 4),
                            Text(
                              widget.shop.rating.toString(),
                              style:
                              const TextStyle(fontWeight: FontWeight.bold),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      const Icon(Icons.location_on,
                          size: 20, color: Colors.grey),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          widget.shop.address,
                          style:
                          TextStyle(fontSize: 16, color: Colors.grey[600]),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      const Icon(Icons.access_time,
                          size: 20, color: Colors.grey),
                      const SizedBox(width: 8),
                      Text(
                        widget.shop.hours,
                        style:
                        TextStyle(fontSize: 16, color: Colors.grey[600]),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    'About',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    widget.shop.description,
                    style: TextStyle(fontSize: 16, color: Colors.grey[700]),
                  ),
                  const SizedBox(height: 24),
                  const Text(
                    'Menu',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 16),
                  ...categories.map((category) {
                    final items = widget.shop.menu
                        .where((item) => item.category == category)
                        .toList();
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(bottom: 8),
                          child: Text(
                            category,
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                              color: Colors.brown[700],
                            ),
                          ),
                        ),
                        ...items.map((item) => MenuItemCard(
                          item: item,
                          onAddToCart: () => _addToCart(item),
                        )),
                        const SizedBox(height: 16),
                      ],
                    );
                  }),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class MenuItemCard extends StatelessWidget {
  final MenuItem item;
  final VoidCallback onAddToCart;

  const MenuItemCard({
    super.key,
    required this.item,
    required this.onAddToCart,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[300]!),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.name,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Text(
                  '\$${item.price.toStringAsFixed(2)}',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF6F4E37),
                  ),
                ),
              ],
            ),
          ),
          ElevatedButton.icon(
            onPressed: onAddToCart,
            icon: const Icon(Icons.add_shopping_cart, size: 18),
            label: const Text('Add'),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF6F4E37),
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  final CartManager cartManager = CartManager();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Your Cart'),
        actions: [
          if (cartManager.items.isNotEmpty)
            TextButton(
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (context) => AlertDialog(
                    title: const Text('Clear Cart'),
                    content:
                    const Text('Are you sure you want to clear your cart?'),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text('Cancel'),
                      ),
                      TextButton(
                        onPressed: () {
                          cartManager.clearCart();
                          Navigator.pop(context);
                          setState(() {});
                        },
                        child: const Text('Clear'),
                      ),
                    ],
                  ),
                );
              },
              child: const Text(
                'Clear',
                style: TextStyle(color: Colors.white),
              ),
            ),
        ],
      ),
      body: cartManager.items.isEmpty
          ? Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.shopping_cart_outlined,
                size: 64, color: Colors.grey[400]),
            const SizedBox(height: 16),
            Text(
              'Your cart is empty',
              style: TextStyle(fontSize: 18, color: Colors.grey[600]),
            ),
          ],
        ),
      )
          : Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: cartManager.items.length,
              itemBuilder: (context, index) {
                final cartItem = cartManager.items[index];
                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                cartItem.menuItem.name,
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                cartItem.shopName,
                                style: TextStyle(
                                  fontSize: 14,
                                  color: Colors.grey[600],
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                '\$${cartItem.menuItem.price.toStringAsFixed(2)}',
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF6F4E37),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Row(
                          children: [
                            IconButton(
                              icon: const Icon(Icons.remove_circle_outline),
                              onPressed: () {
                                setState(() {
                                  cartManager.updateQuantity(
                                    cartItem.menuItem.id,
                                    cartItem.quantity - 1,
                                  );
                                });
                              },
                            ),
                            Text(
                              '${cartItem.quantity}',
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            IconButton(
                              icon: const Icon(Icons.add_circle_outline),
                              onPressed: () {
                                setState(() {
                                  cartManager.updateQuantity(
                                    cartItem.menuItem.id,
                                    cartItem.quantity + 1,
                                  );
                                });
                              },
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.3),
                  spreadRadius: 2,
                  blurRadius: 5,
                ),
              ],
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Total:',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      '\$${cartManager.total.toStringAsFixed(2)}',
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF6F4E37),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const BillScreen(),
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF6F4E37),
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text(
                      'Proceed to Bill',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class BillScreen extends StatefulWidget {
  const BillScreen({super.key});

  @override
  State<BillScreen> createState() => _BillScreenState();
}

class _BillScreenState extends State<BillScreen> {
  final CartManager cartManager = CartManager();

  void _placeOrder() async {
    await cartManager.placeOrder();
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Order placed successfully!'),
          backgroundColor: Colors.green,
        ),
      );
      Navigator.of(context).popUntil((route) => route.isFirst);
    }
  }

  @override
  Widget build(BuildContext context) {
    final subtotal = cartManager.total;
    final tax = subtotal * 0.08;
    final total = subtotal + tax;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Bill Summary'),
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Order Details',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 20),
                  ...cartManager.items.map((item) {
                    final itemTotal = item.menuItem.price * item.quantity;
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  item.menuItem.name,
                                  style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                Text(
                                  '${item.quantity} × \$${item.menuItem.price.toStringAsFixed(2)}',
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: Colors.grey[600],
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Text(
                            '\$${itemTotal.toStringAsFixed(2)}',
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    );
                  }),
                  const Divider(height: 32, thickness: 1),
                  _buildBillRow('Subtotal', subtotal),
                  const SizedBox(height: 8),
                  _buildBillRow('Tax (8%)', tax),
                  const Divider(height: 32, thickness: 2),
                  _buildBillRow('Total', total, isTotal: true),
                  const SizedBox(height: 32),
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.brown[50],
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.info_outline, color: Colors.brown[700]),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            'Your order will be prepared shortly after confirmation.',
                            style: TextStyle(
                              color: Colors.brown[700],
                              fontSize: 14,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.3),
                  spreadRadius: 2,
                  blurRadius: 5,
                ),
              ],
            ),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _placeOrder,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text(
                  'Confirm & Pay',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBillRow(String label, double amount, {bool isTotal = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: isTotal ? 20 : 16,
            fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
          ),
        ),
        Text(
          '\$${amount.toStringAsFixed(2)}',
          style: TextStyle(
            fontSize: isTotal ? 24 : 16,
            fontWeight: FontWeight.bold,
            color: isTotal ? const Color(0xFF6F4E37) : Colors.black,
          ),
        ),
      ],
    );
  }
}

class OrderHistoryScreen extends StatelessWidget {
  const OrderHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final CartManager cartManager = CartManager();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Order History'),
      ),
      body: cartManager.orderHistory.isEmpty
          ? Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.receipt_long, size: 64, color: Colors.grey[400]),
            const SizedBox(height: 16),
            Text(
              'No orders yet',
              style: TextStyle(fontSize: 18, color: Colors.grey[600]),
            ),
          ],
        ),
      )
          : ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: cartManager.orderHistory.length,
        itemBuilder: (context, index) {
          final order = cartManager.orderHistory[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 16),
            child: ExpansionTile(
              title: Text(
                'Order #${order.id.substring(order.id.length - 6)}',
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text(
                '${order.shopName} • ${_formatDate(order.date)}',
              ),
              trailing: Text(
                '\$${order.total.toStringAsFixed(2)}',
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF6F4E37),
                ),
              ),
              children: [
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Items:',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      const SizedBox(height: 8),
                      ...order.items.map((item) => Padding(
                        padding: const EdgeInsets.only(bottom: 4),
                        child: Row(
                          mainAxisAlignment:
                          MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                                '${item.quantity}× ${item.menuItem.name}'),
                            Text(
                              '\$${(item.menuItem.price * item.quantity).toStringAsFixed(2)}',
                              style: const TextStyle(
                                  fontWeight: FontWeight.w500),
                            ),
                          ],
                        ),
                      )),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year} ${date.hour}:${date.minute.toString().padLeft(2, '0')}';
  }
}

class FavoritesScreen extends StatelessWidget {
  final List<CoffeeShop> favorites;
  final Function(String) onToggleFavorite;
  final Set<String> favoriteIds;

  const FavoritesScreen({
    super.key,
    required this.favorites,
    required this.onToggleFavorite,
    required this.favoriteIds,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Favorites'),
      ),
      body: favorites.isEmpty
          ? Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.favorite_border,
                size: 64, color: Colors.grey[400]),
            const SizedBox(height: 16),
            Text(
              'No favorites yet',
              style: TextStyle(fontSize: 18, color: Colors.grey[600]),
            ),
            const SizedBox(height: 8),
            Text(
              'Tap the heart icon to add favorites',
              style: TextStyle(fontSize: 14, color: Colors.grey[500]),
            ),
          ],
        ),
      )
          : ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: favorites.length,
        itemBuilder: (context, index) {
          final shop = favorites[index];
          return CoffeeShopCard(
            shop: shop,
            isFavorite: true,
            onFavoriteToggle: () => onToggleFavorite(shop.id),
            onUpdate: () {},
          );
        },
      ),
    );
  }
}