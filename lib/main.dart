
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
        colorSchemeSeed: const Color(0xFF3949AB),
        scaffoldBackgroundColor: const Color(0xFFF5F6FC),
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

  String recherche = '';

  final List<Map<String, dynamic>> categories = [
    {'nom': 'Sciences', 'icone': Icons.science, 'couleur': Colors.blue},
    {'nom': 'Histoire', 'icone': Icons.account_balance, 'couleur': Colors.brown},
    {'nom': 'Géographie', 'icone': Icons.public, 'couleur': Colors.green},
    {'nom': 'Technologie', 'icone': Icons.computer, 'couleur': Colors.indigo},
    {'nom': 'Nature', 'icone': Icons.eco, 'couleur': Colors.teal},
    {'nom': 'Culture', 'icone': Icons.palette, 'couleur': Colors.deepOrange},
    {'nom': 'Médecine', 'icone': Icons.medical_services, 'couleur': Colors.red},
    {'nom': 'Astronomie', 'icone': Icons.rocket_launch, 'couleur': Colors.purple},
  ];

  final List<Map<String, String>> articles = [
    {
      'titre': 'Les mystères de l’Univers',
      'description': 'Découvrez les planètes, les étoiles et les galaxies.',
      'categorie': 'Astronomie',
      'emoji': '🌌',
    },
    {
      'titre': 'Le corps humain',
      'description': 'Explorez les secrets du fonctionnement humain.',
      'categorie': 'Sciences',
      'emoji': '🧬',
    },
    {
      'titre': 'Les civilisations anciennes',
      'description': 'Voyagez à travers les grandes civilisations.',
      'categorie': 'Histoire',
      'emoji': '🏛️',
    },
    {
      'titre': 'Les merveilles de la nature',
      'description': 'Découvrez les animaux et les écosystèmes.',
      'categorie': 'Nature',
      'emoji': '🌳',
    },
  ];

  @override
  Widget build(BuildContext context) {
    final resultats = articles.where((article) {
      return article['titre']!.toLowerCase().contains(
            recherche.toLowerCase(),
          ) ||
          article['categorie']!.toLowerCase().contains(
            recherche.toLowerCase(),
          );
    }).toList();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF283593),
        foregroundColor: Colors.white,
        title: const Row(
          children: [
            Icon(Icons.menu_book, size: 30),
            SizedBox(width: 10),
            Text(
              'ENCYCLOPÉDIA',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                letterSpacing: 1,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.notifications_none),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [
                    Color(0xFF283593),
                    Color(0xFF7986CB),
                  ],
                ),
                borderRadius: BorderRadius.circular(22),
                boxShadow: [
                  BoxShadow(
                    color: Colors.indigo.withOpacity(0.25),
                    blurRadius: 15,
                    offset: const Offset(0, 7),
                  ),
                ],
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'LE SAVOIR À PORTÉE DE MAIN',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 12,
                      letterSpacing: 1.5,
                    ),
                  ),
                  SizedBox(height: 12),
                  Text(
                    'Explorez le monde\nsans limites ! 🌍',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 27,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 12),
                  Text(
                    'Une encyclopédie universelle pour apprendre, comprendre et découvrir.',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                    ),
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
              ),
            ),

            const SizedBox(height: 12),

            TextField(
              controller: searchController,
              onChanged: (value) {
                setState(() {
                  recherche = value;
                });
              },
              decoration: InputDecoration(
                hintText: 'Rechercher un sujet...',
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: BorderSide.none,
                ),
              ),
            ),

            const SizedBox(height: 25),

            const Text(
              'Explorer les catégories',
              style: TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 15),

            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: categories.length,
              gridDelegate:
                  const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 1.55,
              ),
              itemBuilder: (context, index) {
                final categorie = categories[index];

                return InkWell(
                  borderRadius: BorderRadius.circular(18),
                  onTap: () {
                    setState(() {
                      recherche = categorie['nom'];
                      searchController.text = recherche;
                    });
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(18),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 8,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          categorie['icone'],
                          color: categorie['couleur'],
                          size: 35,
                          shadows: const [
                            Shadow(
                              blurRadius: 8,
                              color: Colors.black26,
                              offset: Offset(2, 3),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Text(
                          categorie['nom'],
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),

            const SizedBox(height: 28),

            const Text(
              'À découvrir',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 15),

            if (resultats.isEmpty)
              const Padding(
                padding: EdgeInsets.all(20),
                child: Center(
                  child: Text('Aucun article trouvé.'),
                ),
              ),

            ...resultats.map((article) {
              return Card(
                color: Colors.white,
                margin: const EdgeInsets.only(bottom: 12),
                elevation: 2,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: ListTile(
                  contentPadding: const EdgeInsets.all(12),
                  leading: Text(
                    article['emoji']!,
                    style: const TextStyle(fontSize: 38),
                  ),
                  title: Text(
                    article['titre']!,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  subtitle: Padding(
                    padding: const EdgeInsets.only(top: 5),
                    child: Text(article['description']!),
                  ),
                  trailing: const Icon(Icons.arrow_forward_ios, size: 17),
                ),
              );
            }),

            const SizedBox(height: 25),

            const Center(
              child: Text(
                'ENCYCLOPÉDIA © 2026',
                style: TextStyle(
                  color: Colors.grey,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
