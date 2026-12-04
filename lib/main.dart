import 'package:flutter/material.dart';

void main() {
  runApp(const EncyclopediaApp());
}

class EncyclopediaApp extends StatelessWidget {
  const EncyclopediaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'ENCYCLOPÉDIA',
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: const Color(0xFF4935A5),
        scaffoldBackgroundColor: const Color(0xFFF6F5FC),
        fontFamily: 'Roboto',
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController searchController =
      TextEditingController();

  String search = '';

  final List<Map<String, dynamic>> categories = [
    {'name': 'Sciences', 'icon': Icons.science,
      'color': Color(0xFF4169E1)},
    {'name': 'Histoire', 'icon': Icons.account_balance,
      'color': Color(0xFFB77935)},
    {'name': 'Géographie', 'icon': Icons.public,
      'color': Color(0xFF159B83)},
    {'name': 'Technologie', 'icon': Icons.memory,
      'color': Color(0xFF7955C7)},
    {'name': 'Nature', 'icon': Icons.park,
      'color': Color(0xFF399B54)},
    {'name': 'Espace', 'icon': Icons.rocket_launch,
      'color': Color(0xFF344B91)},
    {'name': 'Santé', 'icon': Icons.health_and_safety,
      'color': Color(0xFFE15B73)},
    {'name': 'Arts et culture', 'icon': Icons.palette,
      'color': Color(0xFFDA8B36)},
  ];

  @override
  Widget build(BuildContext context) {
    final filteredCategories = categories.where((item) {
      return item['name']
          .toString()
          .toLowerCase()
          .contains(search.toLowerCase());
    }).toList();

    return Scaffold(
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(11),
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: [
                                Color(0xFF7255D9),
                                Color(0xFF352477),
                              ],
                            ),
                            borderRadius: BorderRadius.circular(15),
                          ),
                          child: const Icon(
                            Icons.menu_book,
                            color: Colors.white,
                            size: 30,
                          ),
                        ),
                        const SizedBox(width: 12),
                        const Expanded(
                          child: Column(
                            crossAxisAlignment:
                                CrossAxisAlignment.start,
                            children: [
                              Text(
                                'ENCYCLOPÉDIA',
                                style: TextStyle(
                                  fontSize: 21,
                                  fontWeight: FontWeight.bold,
                                  letterSpacing: 1,
                                  color: Color(0xFF33246E),
                                ),
                              ),
                              Text(
                                'Le savoir à portée de main',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Colors.grey,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const Icon(
                          Icons.language,
                          color: Color(0xFF4935A5),
                          size: 28,
                        ),
                      ],
                    ),

                    const SizedBox(height: 28),

                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(22),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [
                            Color(0xFF4935A5),
                            Color(0xFF8164DC),
                          ],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.circular(24),
                      ),
                      child: Column(
                        crossAxisAlignment:
                            CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'EXPLOREZ LE MONDE',
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 12,
                              letterSpacing: 2,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 12),
                          const Text(
                            'La connaissance\nn’a pas de limites !',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 27,
                              height: 1.3,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 12),
                          const Text(
                            'Découvrez les merveilles de notre univers.',
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 14,
                            ),
                          ),
                          const SizedBox(height: 18),
                          Row(
                            children: [
                              const Icon(
                                Icons.auto_awesome,
                                color: Colors.amber,
                              ),
                              const SizedBox(width: 8),
                              const Text(
                                'Apprendre • Découvrir • Comprendre',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 11,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 25),

                    const Text(
                      'Que souhaitez-vous découvrir ?',
                      style: TextStyle(
                        fontSize: 19,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF29243E),
                      ),
                    ),

                    const SizedBox(height: 14),

                    TextField(
                      controller: searchController,
                      onChanged: (value) {
                        setState(() {
                          search = value;
                        });
                      },
                      decoration: InputDecoration(
                        hintText: 'Rechercher un sujet...',
                        prefixIcon: const Icon(Icons.search),
                        filled: true,
                        fillColor: Colors.white,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),

                    const SizedBox(height: 27),

                    const Text(
                      'Explorer les catégories',
                      style: TextStyle(
                        fontSize: 19,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF29243E),
                      ),
                    ),

                    const SizedBox(height: 15),
                  ],
                ),
              ),
            ),

            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              sliver: SliverGrid(
                delegate: SliverChildBuilderDelegate(
                  (context, index) {
                    final item = filteredCategories[index];
                    final Color color = item['color'];

                    return InkWell(
                      borderRadius: BorderRadius.circular(20),
                      onTap: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              '${item['name']} : rubrique en préparation.',
                            ),
                          ),
                        );
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.04),
                              blurRadius: 10,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Container(
                              padding: const EdgeInsets.all(16),
                              decoration: BoxDecoration(
                                color: color.withOpacity(0.12),
                                shape: BoxShape.circle,
                              ),
                              child: Icon(
                                item['icon'],
                                size: 34,
                                color: color,
                              ),
                            ),
                            const SizedBox(height: 12),
                            Text(
                              item['name'],
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF332D49),
                              ),
                            ),
                            const SizedBox(height: 5),
                            const Text(
                              'Découvrir',
                              style: TextStyle(
                                fontSize: 11,
                                color: Colors.grey,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                  childCount: filteredCategories.length,
                ),
                gridDelegate:
                    const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 14,
                  mainAxisSpacing: 14,
                  childAspectRatio: 1.12,
                ),
              ),
            ),

            const SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.all(24),
                child: Center(
                  child: Text(
                    'ENCYCLOPÉDIA © 2026',
                    style: TextStyle(
                      color: Colors.grey,
                      fontSize: 12,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
