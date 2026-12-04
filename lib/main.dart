
import 'package:flutter/material.dart';

void main() {
  runApp(const EncyclopediaApp());
}

class EncyclopediaApp extends StatelessWidget {
  const EncyclopediaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ENCYCLOPÉDIA',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF5F7F3),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF124638),
        ),
        fontFamily: 'Roboto',
      ),
      home: const AccueilPage(),
    );
  }
}

class Categorie {
  final String nom;
  final String emoji;
  final String description;
  final Color couleur;

  const Categorie(
    this.nom,
    this.emoji,
    this.description,
    this.couleur,
  );
}

const categories = [
  Categorie('Géographie', '🌍', 'Pays, continents et capitales', Color(0xFF147D72)),
  Categorie('Histoire', '🏛️', 'Civilisations et grandes dates', Color(0xFF9B682E)),
  Categorie('Sciences', '🧬', 'Découvertes et connaissances', Color(0xFF4269A5)),
  Categorie('Nature', '🦁', 'Animaux et environnement', Color(0xFF39834B)),
  Categorie('Univers', '🪐', 'Planètes et espace', Color(0xFF6651A1)),
  Categorie('Culture', '🎨', 'Arts et traditions du monde', Color(0xFFB45B75)),
];

class AccueilPage extends StatefulWidget {
  const AccueilPage({super.key});

  @override
  State<AccueilPage> createState() => _AccueilPageState();
}

class _AccueilPageState extends State<AccueilPage> {
  final recherche = TextEditingController();

  @override
  void dispose() {
    recherche.dispose();
    super.dispose();
  }

  void ouvrirCategorie(Categorie categorie) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => CategoriePage(categorie: categorie),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final visibles = categories.where((c) {
      return c.nom.toLowerCase().contains(recherche.text.toLowerCase());
    }).toList();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF123D35),
        foregroundColor: Colors.white,
        title: const Text(
          'ENCYCLOPÉDIA',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Les favoris arrivent bientôt.')),
              );
            },
            icon: const Icon(Icons.bookmark_border),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF123D35), Color(0xFF23745B)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(24),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'LE SAVOIR À PORTÉE DE MAIN',
                  style: TextStyle(
                    color: Color(0xFFFFD77A),
                    letterSpacing: 1.2,
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 12),
                const Text(
                  'Explorez le monde\net ses merveilles.',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 27,
                    height: 1.2,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  'Découvrez, apprenez et comprenez.',
                  style: TextStyle(color: Colors.white70),
                ),
                const SizedBox(height: 12),
                const Center(
                  child: Text(
                    '🌍   📚   🪐',
                    style: TextStyle(fontSize: 48),
                  ),
                ),
                const Text(
                  'Une fenêtre ouverte sur les connaissances du monde.',
                  style: TextStyle(color: Colors.white70, fontSize: 12),
                ),
              ],
            ),
          ),
          const SizedBox(height: 22),
          TextField(
            controller: recherche,
            onChanged: (_) => setState(() {}),
            decoration: InputDecoration(
              hintText: 'Rechercher une connaissance...',
              prefixIcon: const Icon(Icons.search),
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: BorderSide.none,
              ),
            ),
          ),
          const SizedBox(height: 24),
          const Text(
            'Explorer les catégories',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Color(0xFF123D35),
            ),
          ),
          const SizedBox(height: 14),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: visibles.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 1.12,
            ),
            itemBuilder: (context, index) {
              final categorie = visibles[index];
              return InkWell(
                borderRadius: BorderRadius.circular(20),
                onTap: () => ouvrirCategorie(categorie),
                child: Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: categorie.couleur.withAlpha(55)),
                    boxShadow: [
                      BoxShadow(
                        color: categorie.couleur.withAlpha(20),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        categorie.emoji,
                        style: const TextStyle(fontSize: 38),
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            categorie.nom,
                            style: TextStyle(
                              color: categorie.couleur,
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            categorie.description,
                            style: const TextStyle(
                              fontSize: 11,
                              color: Colors.black54,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
          const SizedBox(height: 24),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFFFFF3D5),
              borderRadius: BorderRadius.circular(18),
            ),
            child: const Row(
              children: [
                Text('💡', style: TextStyle(fontSize: 30)),
                SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'La connaissance est une richesse qui grandit lorsqu’on la partage.',
                    style: TextStyle(
                      color: Color(0xFF76551B),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: const BottomNavigationBar(
        selectedItemColor: Color(0xFF17664D),
        unselectedItemColor: Colors.grey,
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Accueil',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.explore),
            label: 'Explorer',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.bookmark),
            label: 'Favoris',
          ),
        ],
      ),
    );
  }
}

class CategoriePage extends StatelessWidget {
  final Categorie categorie;

  const CategoriePage({super.key, required this.categorie});

  @override
  Widget build(BuildContext context) {
    final sujets = {
      'Géographie': ['Les continents', 'Les océans', 'La Côte d’Ivoire', 'Les capitales du monde'],
      'Histoire': ['L’Égypte ancienne', 'Les grandes civilisations', 'La Renaissance', 'L’histoire de l’Afrique'],
      'Sciences': ['Le corps humain', 'La cellule', 'L’électricité', 'Les inventions'],
      'Nature': ['Les mammifères', 'Les océans', 'Les forêts tropicales', 'La biodiversité'],
      'Univers': ['Le système solaire', 'La Terre', 'Les étoiles', 'Les galaxies'],
      'Culture': ['Les arts', 'La musique', 'Les langues du monde', 'Les traditions africaines'],
    };

    final liste = sujets[categorie.nom] ?? [];

    return Scaffold(
      appBar: AppBar(
        title: Text(categorie.nom),
        backgroundColor: categorie.couleur,
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              color: categorie.couleur,
              borderRadius: BorderRadius.circular(22),
            ),
            child: Column(
              children: [
                Text(categorie.emoji, style: const TextStyle(fontSize: 65)),
                const SizedBox(height: 8),
                Text(
                  categorie.nom,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  categorie.description,
                  style: const TextStyle(color: Colors.white70),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          const Text(
            'Découvrir les sujets',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          ...liste.map(
            (sujet) => Card(
              color: Colors.white,
              child: ListTile(
                leading: Icon(Icons.menu_book, color: categorie.couleur),
                title: Text(sujet),
                trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => ArticlePage(
                        categorie: categorie,
                        sujet: sujet,
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class ArticlePage extends StatelessWidget {
  final Categorie categorie;
  final String sujet;

  const ArticlePage({
    super.key,
    required this.categorie,
    required this.sujet,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(sujet),
        backgroundColor: categorie.couleur,
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Container(
            height: 190,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [categorie.couleur, categorie.couleur.withAlpha(150)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(24),
            ),
            child: Center(
              child: Text(
                categorie.emoji,
                style: const TextStyle(fontSize: 90),
              ),
            ),
          ),
          const SizedBox(height: 22),
          Text(
            sujet,
            style: const TextStyle(
              fontSize: 27,
              fontWeight: FontWeight.bold,
              color: Color(0xFF123D35),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            'Bienvenue dans cet article de la catégorie ${categorie.nom}.',
            style: const TextStyle(fontSize: 16, height: 1.6),
          ),
          const SizedBox(height: 14),
          const Text(
            'Cet espace présentera des explications détaillées, des illustrations, '
            'des dates importantes et des informations documentées sur ce sujet.',
            style: TextStyle(fontSize: 15, height: 1.7),
          ),
          const SizedBox(height: 20),
          const Text(
            'Contenu encyclopédique à compléter',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: Color(0xFFB17A24),
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Les articles complets, les images 3D et les références documentaires '
            'seront intégrés progressivement dans les prochaines étapes.',
            style: TextStyle(height: 1.6),
          ),
        ],
      ),
    );
  }
}
