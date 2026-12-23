// Partie 5 : Les structures de contrôle

final List<Map<String, dynamic>> catalogue = [
  {'id': 1, 'title': 'Fjallraven Backpack', 'price': 109.95, 'category': "men's clothing", 'rating': 3.9},
  {'id': 2, 'title': 'Mens Casual T-Shirt', 'price': 22.3, 'category': "men's clothing", 'rating': 4.1},
  {'id': 3, 'title': 'Mens Cotton Jacket', 'price': 55.99, 'category': "men's clothing", 'rating': 4.7},
  {'id': 4, 'title': 'Gold Dragon Bracelet', 'price': 695.0, 'category': 'jewelery', 'rating': 4.6},
  {'id': 5, 'title': 'WD 2TB External Hard Drive', 'price': 64.0, 'category': 'electronics', 'rating': 3.3},
  {'id': 6, 'title': 'SanDisk SSD 1TB', 'price': 109.0, 'category': 'electronics', 'rating': 2.9},
];

// Exercice 5.1 : badge de prix 
String badgePrix(double prix) {
  if (prix < 20) {
    return 'Petit prix';
  } else if (prix < 100) {
    return 'Prix moyen';
  } else {
    return 'Premium';
  }
}


//Exercice 5.2 : frais de livraison (ternaire)
double fraisLivraison(double totalPanier) => totalPanier >= 50 ? 0.0 : 5.0;


//Exercice 5.4 : codes promo (switch)
double reductionPromo(String code, double sousTotal) {
  switch (code) {
    case 'BIENVENUE':
      return sousTotal * 0.10;
    case 'TABASKI':
      return sousTotal * 0.20;
    case 'SUNU5':
      return 5.0;
    default:
      print('Code promo invalide');
      return 0.0;
  }
}


void main() {

  print('\n --- Exercice 5.1 : badges --- \n');
  for (var p in catalogue) {
    print('${p['title']} : ${badgePrix(p['price'] as double)} \n');
  }

  
  print('--- Exercice 5.2 : livraison --- \n');
  print('Panier de 30 € : ${fraisLivraison(30)} € \n'); 
  print('Panier de 120 € : ${fraisLivraison(120)} € \n'); 

  
  print('--- Exercice 5.3 : boucles --- \n');

  // for classique
  for (int i = 0; i < catalogue.length; i++) {
    print('${i + 1}. ${catalogue[i]['title']} \n');
  }

  // for-in : on compte
  int nbBienNotes = 0;
  for (var p in catalogue) {
    if ((p['rating'] as double) >= 4) {
      nbBienNotes++;
    }
  }
  print('Produits notés >= 4 : $nbBienNotes \n');

  // while
  int stock = 5;
  while (stock >= 2) {
    stock = stock - 2;
    print('Achat effectué, stock restant : $stock \n');
  }
  print('Rupture de stock');

  print('');
  print('--- Exercice 5.4 : codes promo ---');
  print('BIENVENUE : ${reductionPromo('BIENVENUE', 100)} \n'); 
  print('TABASKI : ${reductionPromo('TABASKI', 100)} \n'); 
  print('SUNU5 : ${reductionPromo('SUNU5', 100)} \n'); 
  print('XYZ : ${reductionPromo('XYZ', 100)} \n'); 


}