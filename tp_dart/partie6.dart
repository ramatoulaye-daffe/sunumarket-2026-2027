// Partie 6 : Mini-projet, le panier SunuMarket en console

final List<Map<String, dynamic>> catalogue = [
  {'id': 1, 'title': 'Fjallraven Backpack', 'price': 109.95, 'category': "men's clothing", 'rating': 3.9},
  {'id': 2, 'title': 'Mens Casual T-Shirt', 'price': 22.3, 'category': "men's clothing", 'rating': 4.1},
  {'id': 3, 'title': 'Mens Cotton Jacket', 'price': 55.99, 'category': "men's clothing", 'rating': 4.7},
  {'id': 4, 'title': 'Gold Dragon Bracelet', 'price': 695.0, 'category': 'jewelery', 'rating': 4.6},
  {'id': 5, 'title': 'WD 2TB External Hard Drive', 'price': 64.0, 'category': 'electronics', 'rating': 3.3},
  {'id': 6, 'title': 'SanDisk SSD 1TB', 'price': 109.0, 'category': 'electronics', 'rating': 2.9},
];

// ===== Fonctions recopiées des parties 4 et 5 =====
double totalLigne(double prix, int quantite) => prix * quantite;

int convertirEnFcfa(double prixEuro) => (prixEuro * 655.957).round();

String formaterPrix(double montant, {String devise = '€', int decimales = 2}) {
  return '${montant.toStringAsFixed(decimales)} $devise';
}

double fraisLivraison(double totalPanier) => totalPanier >= 50 ? 0.0 : 5.0;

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

// ===== Fonctions du panier =====

// Retourne le produit, ou null s'il n'existe pas
Map<String, dynamic>? trouverProduit(int id) {
  for (var p in catalogue) {
    if (p['id'] == id) {
      return p;
    }
  }
  return null;
}

void ajouterAuPanier(Map<int, int> panier, int idProduit, {int quantite = 1}) {
  if (trouverProduit(idProduit) == null) {
    print('Produit introuvable');
    return; 
  }
  
  panier[idProduit] = (panier[idProduit] ?? 0) + quantite;
}

void retirerDuPanier(Map<int, int> panier, int idProduit) {
  int? quantite = panier[idProduit]; 
  if (quantite == null) {
    return; 
  }
  if (quantite <= 1) {
    panier.remove(idProduit); 
  } else {
    panier[idProduit] = quantite - 1;
  }
}

double sousTotal(Map<int, int> panier) {
  double total = 0;
  for (var entree in panier.entries) {
    var produit = trouverProduit(entree.key);
    if (produit != null) {
      total += totalLigne(produit['price'] as double, entree.value);
    }
  }
  return total;
}

void afficherRecu(Map<int, int> panier, {String? codePromo}) {
  print('==== Reçu SunuMarket ====');

  for (var entree in panier.entries) {
    var produit = trouverProduit(entree.key);
    if (produit != null) {
      double ligne = totalLigne(produit['price'] as double, entree.value);
      print('${produit['title']} x${entree.value} : ${formaterPrix(ligne)}');
    }
  }

  // Sous-total
  double st = sousTotal(panier);
  print('Sous-total : ${formaterPrix(st)}');

  // Réduction
  double reduction = 0;
  if (codePromo != null) {
    reduction = reductionPromo(codePromo, st);
    if (reduction > 0) {
      print('Réduction ($codePromo) : -${formaterPrix(reduction)}');
    }
  }

  // Livraison, calculée apres la réduction
  double apresReduction = st - reduction;
  double livraison = fraisLivraison(apresReduction);
  print('Livraison : ${livraison == 0 ? 'offerte' : formaterPrix(livraison)}');

  // Total
  double total = apresReduction + livraison;
  print('Total : ${formaterPrix(total)} soit ${convertirEnFcfa(total)} FCFA');
  print('=========================');
}


void main() {

  Map<int, int> panier = {}; 

  ajouterAuPanier(panier, 1); 
  ajouterAuPanier(panier, 2, quantite: 3); 
  ajouterAuPanier(panier, 5, quantite: 2); 
  ajouterAuPanier(panier, 5);

  retirerDuPanier(panier, 5); 

  ajouterAuPanier(panier, 42);

  print('');
  afficherRecu(panier, codePromo: 'TABASKI');


  //Bonus : les 3 produits les moins chers 

  print('\n --- Bonus : 3 moins chers --- \n');
  var copie = [...catalogue]; 
  copie.sort((a, b) => (a['price'] as double).compareTo(b['price'] as double));
  for (var p in copie.take(3)) {
    print('${p['title']} : ${formaterPrix(p['price'] as double)}');
  }
  print('');


  
}