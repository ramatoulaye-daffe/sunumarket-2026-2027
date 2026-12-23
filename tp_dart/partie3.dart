// Partie 3 : Les lists et les map

void main() {
  // Les données de départ (données par l'énoncé)
  final List<Map<String, dynamic>> catalogue = [
    {'id': 1, 'title': 'Fjallraven Backpack', 'price': 109.95, 'category': "men's clothing", 'rating': 3.9},
    {'id': 2, 'title': 'Mens Casual T-Shirt', 'price': 22.3, 'category': "men's clothing", 'rating': 4.1},
    {'id': 3, 'title': 'Mens Cotton Jacket', 'price': 55.99, 'category': "men's clothing", 'rating': 4.7},
    {'id': 4, 'title': 'Gold Dragon Bracelet', 'price': 695.0, 'category': 'jewelery', 'rating': 4.6},
    {'id': 5, 'title': 'WD 2TB External Hard Drive', 'price': 64.0, 'category': 'electronics', 'rating': 3.3},
    {'id': 6, 'title': 'SanDisk SSD 1TB', 'price': 109.0, 'category': 'electronics', 'rating': 2.9},
  ];

  // Exercice 3.1 : les catégories 
  print('\n --- Exercice 3.1 : catégories --- \n');

  List<String> categories = [
    'electronics',
    'jewelery',
    "men's clothing",
    "women's clothing",
  ];

  print('Nombre : ${categories.length} \n');
  print('Première : ${categories.first} \n');
  print('Dernière : ${categories.last}  \n');

  categories.add('alimentation'); // ajoute à la fin
  print('Contient jewelery ? ${categories.contains('jewelery')} \n');

  categories.remove("women's clothing"); // supprime cet élément
  print('Liste finale : $categories \n');

  print('');


  // Exercice 3.2 : un produit sous forme de map 
  print('--- Exercice 3.2 : un produit (map) --- \n');

  Map<String, dynamic> produit = {...catalogue[0]};

  print('Titre : ${produit['title']} \n');
  print('Prix : ${produit['price']} \n');

  produit['price'] = 99.95; 
  produit['stock'] = 12; 

  print('Nouveau prix : ${produit['price']} \n');
  print('A une description ? ${produit.containsKey('description')} \n');

  print('Toutes les paires :');
  for (var entree in produit.entries) {
    print('${entree.key} -> ${entree.value}');
  }

  print('');


  // Exercice 3.3 : afficher le catalogue
  print('--- Exercice 3.3 : catalogue --- \n');

  for (int i = 0; i < catalogue.length; i++) {
    var p = catalogue[i];
    double prix = p['price'] as double;
    print('${i + 1}. ${p['title']} : ${prix.toStringAsFixed(2)} €');
  }

  print('');


  // Exercice 3.4 : l'opérateur spread 
  print('--- Exercice 3.4 : spread --- \n');

  final nouveautes = [
    {'id': 7, 'title': 'Rain Jacket Women', 'price': 39.99, 'category': "women's clothing", 'rating': 3.8},
    {'id': 8, 'title': 'Silver Ring', 'price': 10.99, 'category': 'jewelery', 'rating': 3.0},
  ];


  // ... "déverse" le contenu d'une liste dans la nouvelle
  final List<Map<String, dynamic>> catalogueComplet = [...nouveautes, ...catalogue];

  print('Taille : ${catalogueComplet.length} \n'); 
  print('Premier : ${catalogueComplet.first['title']} \n'); 
  print('Catalogue d\'origine : ${catalogue.length} produits \n'); 


}