// lib/screens/home_screen.dart
import 'package:flutter/material.dart';
import 'product_detail_screen.dart'; // make sure this file exists at lib/screens/product_detail_screen.dart

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  final List<String> categories = [
    'String',
    'Keyboards',
    'Percussion',
    'Woodwind',
    'DJ & Prod.',
    'Guitar',
    'Piano'
  ];

  final List<Map<String, String>> featuredProducts = [
    {
      'id': 'p1',
      'title': 'Women Printed Kurta',
      'price': '₹1500',
      'image': 'assets/images/onboard1.png'
    },
    {
      'id': 'p2',
      'title': 'HRX by Hrithik Roshan',
      'price': '₹2499',
      'image': 'assets/images/onboard2.png'
    },
  ];

  final List<Map<String, String>> trending = [
    {
      'id': 't1',
      'title': 'Dj and production',
      'image': 'assets/images/onboard1.png'
    },
    {'id': 't2', 'title': 'drums', 'image': 'assets/images/onboard2.png'},
    {'id': 't3', 'title': 'piano', 'image': 'assets/images/onboard3.png'},
  ];

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      backgroundColor: Colors.transparent,
      elevation: 0,
      leading: const Padding(
        padding: EdgeInsets.only(left: 12),
        child: CircleAvatar(
          backgroundColor: Colors.white,
          child: Icon(Icons.menu, color: Colors.black),
        ),
      ),
      title: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: const [
          Icon(Icons.music_note, color: Colors.amber),
          SizedBox(width: 6),
          Text(
            'Instruva',
            style: TextStyle(
              color: Colors.black87,
              fontWeight: FontWeight.w600,
              fontSize: 18,
            ),
          ),
        ],
      ),
      centerTitle: true,
      actions: const [
        Padding(
          padding: EdgeInsets.only(right: 12),
          child: CircleAvatar(
            backgroundColor: Colors.white,
            child: Icon(Icons.person, color: Colors.black87),
          ),
        )
      ],
    );
  }

  Widget _searchBox() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8),
      child: Row(
        children: [
          Expanded(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              height: 48,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: const [
                  BoxShadow(
                      color: Colors.black12,
                      blurRadius: 6,
                      offset: Offset(0, 2))
                ],
              ),
              child: Row(
                children: const [
                  Icon(Icons.search, color: Colors.black54),
                  SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Search any Product..',
                      style: TextStyle(color: Colors.black45),
                    ),
                  ),
                  Icon(Icons.mic, color: Colors.black45),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _categoryList() {
    return SizedBox(
      height: 86,
      child: ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: 12),
        scrollDirection: Axis.horizontal,
        itemBuilder: (context, index) {
          return Column(
            children: [
              CircleAvatar(
                radius: 28,
                backgroundColor: Colors.white,
                child: Image.asset(
                  index % 3 == 0
                      ? 'assets/images/onboard1.png'
                      : index % 3 == 1
                          ? 'assets/images/onboard2.png'
                          : 'assets/images/onboard3.png',
                  width: 34,
                  height: 34,
                  fit: BoxFit.contain,
                ),
              ),
              const SizedBox(height: 8),
              Text(categories[index], style: const TextStyle(fontSize: 12)),
            ],
          );
        },
        separatorBuilder: (_, __) => const SizedBox(width: 12),
        itemCount: categories.length,
      ),
    );
  }

  Widget _bannerCard() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 12),
      child: Container(
        height: 140,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          color: Colors.pink.shade50,
          image: const DecorationImage(
            image: AssetImage('assets/images/onboard3.png'),
            fit: BoxFit.cover,
            opacity: 0.14,
          ),
        ),
        child: Row(
          children: [
            const SizedBox(width: 18),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('50-40% OFF',
                      style:
                          TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 6),
                  const Text('Now in (product)\nAll colours',
                      style: TextStyle(color: Colors.black54)),
                  const SizedBox(height: 10),
                  ElevatedButton(
                    onPressed: () {
                      if (featuredProducts.isNotEmpty) {
                        final p = featuredProducts.first;
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (_) => ProductDetailScreen(product: p)),
                        );
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8)),
                    ),
                    child: const Text('Shop Now →',
                        style: TextStyle(color: Colors.black87)),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
          ],
        ),
      ),
    );
  }

  Widget _dealOfDay() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 6),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.blue.shade50,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text('Deal of the Day',
                      style: TextStyle(fontWeight: FontWeight.bold)),
                  SizedBox(height: 6),
                  Text('22h 55m 20s remaining',
                      style: TextStyle(color: Colors.black54)),
                ],
              ),
            ),
            TextButton(onPressed: () {}, child: const Text('View all →')),
          ],
        ),
      ),
    );
  }

  Widget _productCard(Map<String, String> item) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => ProductDetailScreen(product: item)),
        );
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
          boxShadow: const [
            BoxShadow(
                color: Colors.black12, blurRadius: 6, offset: Offset(0, 2))
          ],
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(10),
                  bottomLeft: Radius.circular(10)),
              child: Image.asset(item['image']!,
                  width: 110, height: 100, fit: BoxFit.cover),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 10.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(item['title']!,
                        style: const TextStyle(fontWeight: FontWeight.w600)),
                    const SizedBox(height: 6),
                    Text(item['price']!,
                        style: const TextStyle(color: Colors.pink)),
                    const SizedBox(height: 6),
                    Row(children: const [
                      Icon(Icons.star, size: 14, color: Colors.amber),
                      SizedBox(width: 6),
                      Text('4.8 (56890)',
                          style:
                              TextStyle(color: Colors.black54, fontSize: 12)),
                    ])
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _trendingRow() {
    return SizedBox(
      height: 140,
      child: ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: 12),
        scrollDirection: Axis.horizontal,
        itemCount: trending.length,
        separatorBuilder: (_, __) => const SizedBox(width: 12),
        itemBuilder: (context, i) {
          final t = trending[i];
          return GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (_) => ProductDetailScreen(product: t)),
              );
            },
            child: Container(
              width: 120,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
                boxShadow: const [
                  BoxShadow(
                      color: Colors.black12,
                      blurRadius: 6,
                      offset: Offset(0, 2))
                ],
              ),
              child: Column(
                children: [
                  ClipRRect(
                    borderRadius:
                        const BorderRadius.vertical(top: Radius.circular(8)),
                    child: Image.asset(t['image']!,
                        height: 78, width: double.infinity, fit: BoxFit.cover),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child:
                        Text(t['title']!, style: const TextStyle(fontSize: 12)),
                  ),
                  const SizedBox(height: 4),
                  const Text('\₹500',
                      style: TextStyle(fontSize: 12, color: Colors.black54)),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _newArrivalsCard() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 12),
      child: Container(
        height: 140,
        decoration: BoxDecoration(
          color: Colors.orange.shade50,
          borderRadius: BorderRadius.circular(12),
          image: const DecorationImage(
            image: AssetImage('assets/images/onboard1.png'),
            fit: BoxFit.cover,
            opacity: 0.12,
          ),
        ),
        child: Row(
          children: [
            const SizedBox(width: 18),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text('New Arrivals',
                      style:
                          TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                  SizedBox(height: 6),
                  Text('Summer/25 Collections',
                      style: TextStyle(color: Colors.black54)),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(right: 12.0),
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(backgroundColor: Colors.pink),
                child: const Text('View all →',
                    style: TextStyle(color: Colors.white)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBody() {
    return ListView(
      padding: const EdgeInsets.only(bottom: 100, top: 8),
      children: [
        _searchBox(),
        const SizedBox(height: 6),
        _categoryList(),
        _bannerCard(),
        _dealOfDay(),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 6),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              Text('All Featured',
                  style: TextStyle(fontWeight: FontWeight.bold)),
              Text('Sort  ·  Filter', style: TextStyle(color: Colors.black54)),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12.0),
          child: Column(
            children: featuredProducts.map((p) => _productCard(p)).toList(),
          ),
        ),
        const SizedBox(height: 8),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 6),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Trending Products',
                  style: TextStyle(fontWeight: FontWeight.bold)),
              TextButton(onPressed: () {}, child: const Text('View all →'))
            ],
          ),
        ),
        _trendingRow(),
        _newArrivalsCard(),
        const SizedBox(height: 20),
      ],
    );
  }

  Widget _buildBottomAppBar() {
    return BottomAppBar(
      shape: const CircularNotchedRectangle(),
      notchMargin: 6,
      child: SizedBox(
        height: 60,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            IconButton(
                icon: const Icon(Icons.home),
                onPressed: () => setState(() => _selectedIndex = 0)),
            IconButton(
                icon: const Icon(Icons.favorite_border),
                onPressed: () => setState(() => _selectedIndex = 1)),
            const SizedBox(width: 48), // space for FAB
            IconButton(
                icon: const Icon(Icons.search),
                onPressed: () => setState(() => _selectedIndex = 2)),
            IconButton(
                icon: const Icon(Icons.settings),
                onPressed: () => setState(() => _selectedIndex = 3)),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(),
      body: _buildBody(),
      bottomNavigationBar: _buildBottomAppBar(),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.white,
        onPressed: () {
          ScaffoldMessenger.of(context)
              .showSnackBar(const SnackBar(content: Text('Cart (simulated)')));
        },
        child: const Icon(Icons.shopping_cart, color: Colors.black87),
      ),
    );
  }
}
