import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class CafeMenuScreen extends StatefulWidget {
  const CafeMenuScreen({super.key});

  @override
  State<CafeMenuScreen> createState() => _CafeMenuScreenState();
}

class _CafeMenuScreenState extends State<CafeMenuScreen> {
  static const _products = <({
    String name,
    String description,
    double price,
  })>[
    (
      name: 'Vanilla Cake',
      description: 'Soft sponge with vanilla cream',
      price: 4.50,
    ),
    (
      name: 'Chocolate Muffin',
      description: 'Chocolate-filled, freshly baked',
      price: 3.25,
    ),
    (
      name: 'Fudge Brownie',
      description: 'Rich chocolate brownie',
      price: 2.75,
    ),
    (
      name: 'Strawberry Cupcake',
      description: 'Strawberry icing and vanilla sponge',
      price: 3.50,
    ),
    (
      name: 'Lemon Tart',
      description: 'Tangy lemon curd in a crisp shell',
      price: 3.75,
    ),
  ];

  String _searchTerm = '';
  bool _showAllProducts = false;
  int _cartCount = 0;
  double _cartTotal = 0;

  void _addToCart(({String name, String description, double price}) product) {
    setState(() {
      _cartCount++;
      _cartTotal += product.price;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('${product.name} added to cart')),
    );
  }

  void _showCartSummary() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          '$_cartCount ${_cartCount == 1 ? 'item' : 'items'} in cart '
          '· \$${_cartTotal.toStringAsFixed(2)}',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final matchingProducts = _products
        .where(
          (product) =>
              product.name.toLowerCase().contains(_searchTerm) ||
              product.description.toLowerCase().contains(_searchTerm),
        )
        .toList();
    final visibleProducts = matchingProducts
        .take(_showAllProducts ? matchingProducts.length : 3)
        .toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Menu'),
        centerTitle: true,
        actions: [
          IconButton(
            tooltip: 'View cart',
            onPressed: _showCartSummary,
            icon: Badge(
              isLabelVisible: _cartCount > 0,
              label: Text('$_cartCount'),
              child: const Icon(Icons.shopping_cart_outlined),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
              child: TextField(
                onChanged: (value) => setState(() {
                  _searchTerm = value.trim().toLowerCase();
                }),
                decoration: InputDecoration(
                  hintText: 'Search menu',
                  prefixIcon: const Icon(Icons.search),
                  filled: true,
                  fillColor: colors.surfaceContainerLow,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
            ),
            Expanded(
              child: matchingProducts.isEmpty
                  ? Center(
                      child: Text(
                        'No menu items found',
                        style: Theme.of(context).textTheme.bodyLarge,
                      ),
                    )
                  : ListView(
                      padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
                      children: [
                        ...visibleProducts.map(
                          (product) => Card(
                            clipBehavior: Clip.antiAlias,
                            child: ListTile(
                              contentPadding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 4,
                              ),
                              leading: CircleAvatar(
                                backgroundColor: colors.tertiaryContainer,
                                child: Icon(
                                  Icons.cake_outlined,
                                  color: colors.onTertiaryContainer,
                                ),
                              ),
                              title: Text(product.name),
                              subtitle: Text(
                                '${product.description}\n'
                                '\$${product.price.toStringAsFixed(2)}',
                              ),
                              isThreeLine: true,
                              trailing: IconButton.filledTonal(
                                tooltip: 'Add ${product.name} to cart',
                                onPressed: () => _addToCart(product),
                                icon: const Icon(Icons.add),
                              ),
                            ),
                          ),
                        ),
                        if (matchingProducts.length > 3)
                          Padding(
                            padding: const EdgeInsets.only(top: 8),
                            child: OutlinedButton.icon(
                              onPressed: () => setState(() {
                                _showAllProducts = !_showAllProducts;
                              }),
                              icon: Icon(
                                _showAllProducts
                                    ? Icons.expand_less
                                    : Icons.expand_more,
                              ),
                              label: Text(
                                _showAllProducts ? 'Show Less' : 'View More',
                              ),
                            ),
                          ),
                      ],
                    ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
              child: SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: _cartCount == 0 ? null : _showCartSummary,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    child: Row(
                      children: [
                        const Icon(Icons.shopping_cart_outlined),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            'View Cart ($_cartCount '
                            '${_cartCount == 1 ? 'item' : 'items'})',
                            textAlign: TextAlign.left,
                          ),
                        ),
                        Text('\$${_cartTotal.toStringAsFixed(2)}'),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
          NavigationBar(
            selectedIndex: 1,
            onDestinationSelected: (index) {
              if (index == 0) {
                context.go('/home');
              } else if (index == 2) {
                _showCartSummary();
              } else if (index == 3) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Profile will be added later.')),
                );
              }
            },
            destinations: const [
              NavigationDestination(
                icon: Icon(Icons.home_outlined),
                label: 'Home',
              ),
              NavigationDestination(
                icon: Icon(Icons.list_alt_outlined),
                selectedIcon: Icon(Icons.list_alt),
                label: 'Orders',
              ),
              NavigationDestination(
                icon: Icon(Icons.shopping_cart_outlined),
                label: 'Cart',
              ),
              NavigationDestination(
                icon: Icon(Icons.person_outline),
                label: 'Profile',
              ),
            ],
          ),
        ],
      ),
    );
  }
}