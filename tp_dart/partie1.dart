
// Partie 1 : variables ,types et constantes
void main() {

  // Exercice 1.1 : fiche produit 
  String titre = 'Fjallraven Backpack';
  double prix = 109.95;
  int stock = 12;
  bool enPromo = true;

  print('\n$titre : $prix € ($stock en stock)\n') ;


  // Exercice 1.2 : nférence de type
  var titre2 = 'Fjallraven Backpack';
  var prix2 = 109.95;
  var stock2 = 12;
  var enPromo2 = true;

  print('$titre2 / $prix2 / $stock2 / $enPromo2 \n');

  // prix2 = 'cher';
  /*Réponse Q1.2:
   erreur de compilation. Avec var, Dart fixe le type
   à la première valeur (double). On ne peut pas y mettre du texte. */


  // Exercice 1.3 : const ou final ? 
  const nomApp = 'SunuMarket';
  const tauxFcfa = 655.957;
  final dateCommande = DateTime.now();

  /* Réponses Q1.3:
    - nomApp : const, car le nom est connu à l'avance et ne change jamais.
    - tauxFcfa : const, car la parité est fixe.
    - dateCommande : final, car sa valeur n'est connue qu'à l'exécution.
    const demande une valeur connue avant l'exécution, donc
    DateTime.now() ne peut pas être const. */

  print('Commande passée le $dateCommande \n');


  // Exercice 1.4 : prix en FCFA 
  int prixFcfa = (prix * tauxFcfa).round();
  print('Prix : $prix € soit $prixFcfa FCFA \n');


  // Exercice 1.5 : étiquette multiligne 
  print('''
    ==== $nomApp ====
    $titre
    Prix : $prix €
    En promo : $enPromo
    ===================='''
  );
  print('');

}