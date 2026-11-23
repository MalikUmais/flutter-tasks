import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  static const _shops = <({String name, String description, bool isOpen})>[
    (
      name: 'My Majestic Hut',
      description: 'Cakes, pastries and sweet treats',
      isOpen: true,
    ),
    (
      name: 'Bo Huts',
      description: 'Fresh bakes made on campus',
      isOpen: true,
    ),
    (
      name: 'Campus Crumbs',
      description: 'Cookies, brownies and more',
      isOpen: false,
    ),
    (
      name: 'Sugar Corner',
      description: 'Celebration cakes and cupcakes',
      isOpen: true,
    ),
  ];

  String _searchTerm = '';
  bool _openOnly = false;
  bool _showAllShops = false;

  void _showComingSoon(String destination) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('$destination will be added later.')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final filteredShops = _shops.where((shop) {
      final matchesSearch = shop.name.toLowerCase().contains(_searchTerm);
      return matchesSearch && (!_openOnly || shop.isOpen);
    }).toList();
    final visibleShops = filteredShops
        .take(_showAllShops ? filteredShops.length : 2)
        .toList();

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text('CB'),
        actions: [
          IconButton(
            tooltip: 'Cart',
            onPressed: () => _showComingSoon('Cart'),
            icon: const Badge(
              label: Text('1'),
              child: Icon(Icons.shopping_bag_outlined),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
          children: [
            Text(
              'Hi, Jannah!',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
            ),
            const SizedBox(height: 16),
            TextField(
              onChanged: (value) => setState(() {
                _searchTerm = value.trim().toLowerCase();
              }),
              decoration: InputDecoration(
                hintText: 'Search for food',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: IconButton(
                  tooltip: _openOnly ? 'Show all shops' : 'Show open shops',
                  onPressed: () => setState(() => _openOnly = !_openOnly),
                  icon: Icon(
                    Icons.tune,
                    color: _openOnly ? colors.primary : null,
                  ),
                ),
                filled: true,
                fillColor: colors.surfaceContainerLow,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
            const SizedBox(height: 16),
            Card(
              child: InkWell(
                borderRadius: BorderRadius.circular(8),
                onTap: () => context.push('/detail'),
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Row(
                    children: [
                      CircleAvatar(
                        backgroundColor: colors.secondaryContainer,
                        child: Icon(
                          Icons.receipt_long_outlined,
                          color: colors.onSecondaryContainer,
                        ),
                      ),
                      const SizedBox(width: 12),
                      const Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '1 order in progress',
                              style: TextStyle(fontWeight: FontWeight.w600),
                            ),
                            SizedBox(height: 4),
                            Text('Track your latest order'),
                          ],
                        ),
                      ),
                      TextButton(
                        onPressed: () => context.push('/detail'),
                        child: const Text('View'),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 24),
            Row(
              children: [
                Expanded(
                  child: Text(
                    'Cakes on Campus',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                  ),
                ),
                if (_openOnly)
                  TextButton.icon(
                    onPressed: () => setState(() => _openOnly = false),
                    icon: const Icon(Icons.close, size: 18),
                    label: const Text('Open only'),
                  ),
              ],
            ),
            const SizedBox(height: 8),
            if (visibleShops.isEmpty)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 32),
                child: Column(
                  children: [
                    Icon(
                      Icons.storefront_outlined,
                      size: 36,
                      color: colors.onSurfaceVariant,
                    ),
                    const SizedBox(height: 8),
                    const Text('No shops found'),
                  ],
                ),
              )
            else
              ...visibleShops.map(
                (shop) => Card(
                  clipBehavior: Clip.antiAlias,
                  child: ListTile(
                    onTap: () => context.push('/menu'),
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 6,
                    ),
                    leading: CircleAvatar(
                      backgroundColor: colors.tertiaryContainer,
                      child: Icon(
                        Icons.cake_outlined,
                        color: colors.onTertiaryContainer,
                      ),
                    ),
                    title: Text(shop.name),
                    subtitle: Text(shop.description),
                    trailing: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          shop.isOpen ? 'Open' : 'Closed',
                          style: TextStyle(
                            color: shop.isOpen
                                ? colors.primary
                                : colors.onSurfaceVariant,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const Icon(Icons.chevron_right, size: 18),
                      ],
                    ),
                  ),
                ),
              ),
            if (filteredShops.length > 2)
              Padding(
                padding: const EdgeInsets.only(top: 8),
                child: OutlinedButton.icon(
                  onPressed: () => setState(() {
                    _showAllShops = !_showAllShops;
                  }),
                  icon: Icon(
                    _showAllShops ? Icons.expand_less : Icons.expand_more,
                  ),
                  label: Text(_showAllShops ? 'Show Less' : 'View More'),
                ),
              ),
          ],
        ),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: 0,
        onDestinationSelected: (index) {
          if (index != 0) {
            _showComingSoon(
              ['Home', 'Browse', 'Cart', 'Profile'][index],
            );
          }
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.list_alt_outlined),
            label: 'Browse',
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
    );
  }
}