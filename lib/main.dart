import 'package:flutter/material.dart';

// Point d'entrée de l'application
void main() => runApp(const MyApp());

// Widget principal de l'application
class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'appel',
      theme: ThemeData(
        primarySwatch: Colors.indigo,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: const ProductsPage(),
    );
  }
}

// Modèle de données pour un produit
class Product {
  final String name;   // Nom du produit
  final String image;  // Chemin de l'image
  final String price;  // Prix du produit
  final double rating; // Note sur 5
  final String cpu;    // Processeur
  final String gpu;    // Carte graphique
  const Product({
    required this.name,
    required this.image,
    required this.price,
    required this.rating,
    required this.cpu,
    required this.gpu,
  });
}

// Page principale affichant la liste des produits
class ProductsPage extends StatefulWidget {
  const ProductsPage({super.key});

  @override
  State<ProductsPage> createState() => _ProductsPageState();
}

class _ProductsPageState extends State<ProductsPage> {
  // Liste complète de tous les produits
  final List<Product> allProducts = const [
    Product(name: 'iPhone 17 Pro Max', image: 'images/17.jpg', price: '410,000 DA', rating: 5, cpu: 'A19 Bionic', gpu: 'Apple GPU 6-core'),
    Product(name: 'iPhone 16 Pro Max', image: 'images/16.jpg', price: '490,000 DA', rating: 4.8, cpu: 'A18 Pro', gpu: 'Apple GPU 6-core'),
    Product(name: 'iPhone 15 Pro Max', image: 'images/15.jpg', price: '430,000 DA', rating: 4.7, cpu: 'A17 Pro', gpu: 'Apple GPU 6-core'),
    Product(name: 'iPhone 14 Pro Max', image: 'images/14.jpg', price: '280,000 DA', rating: 4.4, cpu: 'A16 Bionic', gpu: 'Apple GPU 5-core'),
    Product(name: 'iPhone 13 Pro Max', image: 'images/13.jpg', price: '320,000 DA', rating: 4.5, cpu: 'A15 Bionic', gpu: 'Apple GPU 5-core'),
    Product(name: 'Samsung Galaxy S25 Ultra', image: 'images/25.jpg', price: '130,000 DA', rating: 4.9, cpu: 'Snapdragon 8 Gen 4', gpu: 'Adreno Next-Gen'),
    Product(name: 'Samsung Galaxy S24 Ultra', image: 'images/24.jpg', price: '800,000 DA', rating: 4.7, cpu: 'Snapdragon 8 Gen 3', gpu: 'Adreno 750'),
    Product(name: 'Samsung Galaxy S24 Ultra (512GB)', image: 'images/23.jpg', price: '750,000 DA', rating: 4.6, cpu: 'Snapdragon 8 Gen 3', gpu: 'Adreno 750'),
    Product(name: 'Google Pixel 9 Pro', image: 'images/9.jpg', price: '280,000 DA', rating: 4.6, cpu: 'Tensor G4', gpu: 'Mali-G715'),
    Product(name: 'Google Pixel 8 Pro', image: 'images/8.jpg', price: '240,000 DA', rating: 4.5, cpu: 'Tensor G3', gpu: 'Mali-G715'),
  ];

  // Liste des produits filtrés par la recherche
  List<Product> filteredProducts = [];
  // Contrôleur pour le champ de recherche
  final TextEditingController searchCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    // Au départ, afficher tous les produits
    filteredProducts = allProducts;
  }

  // Fonction de recherche
  void search(String text) {
    setState(() {
      filteredProducts = allProducts
          .where((p) => p.name.toLowerCase().contains(text.toLowerCase()))
          .toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Barre d'application avec gradient et barre de recherche
      appBar: AppBar(
        elevation: 2,
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF4BB53F), Color(0xFFDA0921)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
        title: Row(
          children: [
            Expanded(
              // Champ de recherche intégré dans l'AppBar
              child: TextField(
                controller: searchCtrl,
                onChanged: search,
                style: const TextStyle(color: Colors.white),
                decoration: const InputDecoration(
                  hintText: "Rechercher...",
                  hintStyle: TextStyle(color: Colors.white70),
                  border: InputBorder.none,
                  prefixIcon: Icon(Icons.search, color: Colors.white),
                ),
              ),
            ),
          ],
        ),
        actions: [
          // Bouton panier
          IconButton(
            icon: const Icon(Icons.shopping_cart_outlined),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Cart is empty')),
              );
            },
          ),
          // Menu déroulant pour le tri et filtrage
          PopupMenuButton<String>(
            onSelected: (v) => ScaffoldMessenger.of(context)
                .showSnackBar(SnackBar(content: Text('Selected: $v'))),
            itemBuilder: (context) => const [
              PopupMenuItem(value: 'Sort: Price ↑', child: Text('Sort: Price ↑')),
              PopupMenuItem(value: 'Sort: Price ↓', child: Text('Sort: Price ↓')),
              PopupMenuItem(value: 'Filter: RTX 40xx', child: Text('Filter: RTX 40xx')),
            ],
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        // Grille de produits (2 colonnes)
        child: GridView.builder(
          itemCount: filteredProducts.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: 0.95,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
          ),
          itemBuilder: (context, index) {
            final p = filteredProducts[index];
            return Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
              elevation: 6,
              clipBehavior: Clip.hardEdge,
              child: Column(
                children: [
                  // Section image du produit
                  Expanded(
                    flex: 6,
                    child: Stack(
                      children: [
                        // Image cliquable du produit
                        Positioned.fill(
                          child: Ink.image(
                            image: AssetImage(p.image),
                            fit: BoxFit.cover,
                            child: InkWell(
                              // Navigation vers la page de détails au clic
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => ProductDetailPage(product: p),
                                  ),
                                );
                              },
                            ),
                          ),
                        ),
                        // Badge de note en haut à gauche
                        Positioned(
                          left: 8,
                          top: 8,
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                            decoration: BoxDecoration(
                              color: Colors.black54,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Row(
                              children: [
                                const Icon(Icons.star, size: 14, color: Colors.amber),
                                const SizedBox(width: 6),
                                Text(p.rating.toString(), style: const TextStyle(color: Colors.white, fontSize: 12)),
                              ],
                            ),
                          ),
                        ),
                        // Badge de prix en haut à droite
                        Positioned(
                          right: 8,
                          top: 8,
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                            decoration: BoxDecoration(
                              color: Colors.white70,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(p.price, style: const TextStyle(fontWeight: FontWeight.bold)),
                          ),
                        ),
                      ],
                    ),
                  ),
                  // Section informations et boutons
                  Expanded(
                    flex: 4,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Nom du produit
                          Text(p.name, style: const TextStyle(fontWeight: FontWeight.w700)),
                          const SizedBox(height: 6),
                          // Spécifications (CPU et GPU)
                          Text('${p.cpu} • ${p.gpu}', style: const TextStyle(fontSize: 12, color: Colors.black54)),
                          const Spacer(),
                          // Boutons d'action
                          Row(
                            children: [
                              Expanded(
                                child: OutlinedButton.icon(
                                  onPressed: () {},
                                  icon: const Icon(Icons.favorite_border),
                                  label: const Text('Wishlist'),
                                ),
                              ),
                              const SizedBox(width: 8),
                              ElevatedButton.icon(
                                // Navigation vers la page de détails
                                onPressed: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => ProductDetailPage(product: p),
                                    ),
                                  );
                                },
                                icon: const Icon(Icons.shopping_cart),
                                label: const Text('Buy'),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

// Page de détails d'un produit
class ProductDetailPage extends StatelessWidget {
  final Product product; // Produit à afficher

  const ProductDetailPage({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Barre d'application avec gradient
      appBar: AppBar(
        elevation: 2,
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF4BB53F), Color(0xFFDA0921)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
        title: const Text('Détails du produit'),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image principale avec animation Hero
            Hero(
              tag: product.name, // Tag pour l'animation de transition
              child: Container(
                height: 400,
                width: double.infinity,
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage(product.image),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Nom du produit en grand
                  Text(
                    product.name,
                    style: const TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),

                  // Section prix et note
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // Prix en vert
                      Text(
                        product.price,
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Colors.green,
                        ),
                      ),
                      // Badge de note avec étoile
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          color: Colors.amber,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Row(
                          children: [
                            const Icon(Icons.star, size: 20, color: Colors.white),
                            const SizedBox(width: 6),
                            Text(
                              product.rating.toString(),
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 24),
                  const Divider(),
                  const SizedBox(height: 16),

                  // Section spécifications techniques
                  const Text(
                    'Spécifications techniques',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Lignes de spécifications
                  _buildSpecRow('Processeur', product.cpu),
                  const SizedBox(height: 12),
                  _buildSpecRow('GPU', product.gpu),
                  const SizedBox(height: 12),
                  _buildSpecRow('Note', '${product.rating}/5.0'),

                  const SizedBox(height: 24),
                  const Divider(),
                  const SizedBox(height: 16),

                  // Section description
                  const Text(
                    'Description',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  // Texte de description du produit
                  Text(
                    'Ce ${product.name} offre des performances exceptionnelles avec son processeur ${product.cpu} et son GPU ${product.gpu}. Idéal pour tous vos besoins quotidiens et professionnels.',
                    style: const TextStyle(
                      fontSize: 16,
                      color: Colors.black87,
                      height: 1.5,
                    ),
                  ),

                  const SizedBox(height: 32),

                  // Boutons d'action principaux
                  Row(
                    children: [
                      // Bouton Wishlist
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text('${product.name} ajouté à la wishlist')),
                            );
                          },
                          icon: const Icon(Icons.favorite_border, size: 24),
                          label: const Text('Ajouter à la wishlist', style: TextStyle(fontSize: 16)),
                          style: OutlinedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            side: const BorderSide(width: 2),
                          ),
                        ),
                      ),
                      const SizedBox(width: 16),
                      // Bouton Acheter
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text('${product.name} ajouté au panier')),
                            );
                          },
                          icon: const Icon(Icons.shopping_cart, size: 24),
                          label: const Text('Acheter', style: TextStyle(fontSize: 16)),
                          style: ElevatedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            backgroundColor: Colors.indigo,
                            foregroundColor: Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Widget pour construire une ligne de spécification
  Widget _buildSpecRow(String label, String value) {
    return Row(
      children: [
        // Label (gauche)
        SizedBox(
          width: 120,
          child: Text(
            label,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: Colors.black54,
            ),
          ),
        ),
        // Valeur (droite)
        Expanded(
          child: Text(
            value,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    );
  }
}