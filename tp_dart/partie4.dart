// Partie 4 : Les fonctions

final List<Map<String, dynamic>> catalogue = [
  {'id': 1, 'title': 'Fjallraven Backpack', 'price': 109.95, 'category': "men's clothing", 'rating': 3.9},
  {'id': 2, 'title': 'Mens Casual T-Shirt', 'price': 22.3, 'category': "men's clothing", 'rating': 4.1},
  {'id': 3, 'title': 'Mens Cotton Jacket', 'price': 55.99, 'category': "men's clothing", 'rating': 4.7},
  {'id': 4, 'title': 'Gold Dragon Bracelet', 'price': 695.0, 'category': 'jewelery', 'rating': 4.6},
  {'id': 5, 'title': 'WD 2TB External Hard Drive', 'price': 64.0, 'category': 'electronics', 'rating': 3.3},
  {'id': 6, 'title': 'SanDisk SSD 1TB', 'price': 109.0, 'category': 'electronics', 'rating': 2.9},
];

//Exercice 4.1 : Total d'une ligne de panier 
double totalLigne(double prix, int quantite) {
  return prix * quantite;
}

//Exercice 4.2 : fonction fléchée 
int convertirEnFcfa(double prixEuro) => (prixEuro * 655.957).round();


//Exercice 4.3 : paramètres nommés avec valeur par défaut 
String formaterPrix(double montant, {String devise = '€', int decimales = 2}) {
  return '${montant.toStringAsFixed(decimales)} $devise';
}


//Exercice 4.4 : Le mot cle required
double appliquerRemise({required double prix, double pourcentage = 10}) {
  return prix - (prix * pourcentage / 100);
}

//Exercice 4.5 : paramètre positionnel optionnel
String messageBienvenue(String prenom, [String? ville]) {
  if (ville == null) {
    return 'Bienvenue sur SunuMarket, $prenom !';
  }
  return 'Bienvenue sur SunuMarket, $prenom de $ville !';
}

//Exercice 4.6 : Fonctions anonymes et fonctions en argument
List<Map<String, dynamic>> filtrer(
  List<Map<String, dynamic>> produits,
  bool Function(Map<String, dynamic>) critere,
) {
  return produits.where(critere).toList();
}

void main() {

  print('\n --- Exercice 4.1 : totalLigne --- \n');
  print(totalLigne(22.3, 3)); 
  print(totalLigne(22.3, 3).toStringAsFixed(2));

 
  print('\n --- Exercice 4.2 : convertirEnFcfa --- \n');
  print(convertirEnFcfa(109.95));

  
  print('\n --- Exercice 4.3 : formaterPrix --- \n');
  print(formaterPrix(22.3)); 
  print(formaterPrix(14628, devise: 'FCFA', decimales: 0)); 

 
  print('\n --- Exercice 4.4 : appliquerRemise --- \n');
  print(appliquerRemise(prix: 64.0).toStringAsFixed(2)); 
  print(appliquerRemise(prix: 55.99, pourcentage: 20).toStringAsFixed(2)); 
 
 
  print('\n --- Exercice 4.5 : messageBienvenue --- \n');
  print(messageBienvenue('Awa'));
  print(messageBienvenue('Awa', 'Thiès'));


  print('\n --- Exercice 4.6 : fonctions anonymes --- \n');

  // where : garde les produits qui respectent la condition
  var moinsDe100 = catalogue.where((p) => (p['price'] as double) < 100);
  print('Moins de 100 € :');
  for (var p in moinsDe100) {
    print('  - ${p['title']}');
  }

  // map : transforme chaque élément
  var titresMaj = catalogue.map((p) => (p['title'] as String).toUpperCase()).toList();
  print('\n Titres en majuscules : $titresMaj \n');

  // fold : accumule une valeur (ici, une somme)
  double total = catalogue.fold(0.0, (somme, p) => somme + (p['price'] as double));
  double moyenne = total / catalogue.length;
  print('Valeur totale : ${total.toStringAsFixed(2)} € \n');
  print('Prix moyen : ${moyenne.toStringAsFixed(2)} € \n');

  // filtrer : on passe le critère en argument
  var electronics = filtrer(catalogue, (p) => p['category'] == 'electronics');
  print('Electronics : ${electronics.map((p) => p['title']).toList()} \n');

  var bienNotes = filtrer(catalogue, (p) => (p['rating'] as double) >= 4);
  print('Note >= 4 : ${bienNotes.map((p) => p['title']).toList()} \n');


}