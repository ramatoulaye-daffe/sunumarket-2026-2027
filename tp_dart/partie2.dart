// Partie 2 : Null safety

void main() {

  //Exercice 2.1 : description facultative 
  String? description; 

  print('\n Longueur : ${description?.length}'); 
  print('Texte : ${description ?? 'Pas de description'} \n');

  description = 'Un sac solide pour tous les jours';
  print('Longueur : ${description?.length}'); 
  print('Texte : ${description ?? 'Pas de description'} \n');


  //Exercice 2.2 : note client 
  double? note;

  note = null;
  print(note != null ? 'Note : $note/5' : 'Pas encore noté \n');

  note = 4.5;
  print(note != null ? 'Note : $note/5' : 'Pas encore noté \n');
  print('');

  // Exercice 2.3 : l'opérateur ! 
  String? texte; 

  // print(texte!.length);

  /*Réponse Q2.3:
    Quand la variable vaut null, texte!.length fait planter le programme
    à l'exécution : "Null check operator used on a null value".
    Le ! dit à Dart "fais-moi confiance, ce n'est pas null".
    On peut l'utiliser sans risque seulement quand on est certain que la
    valeur n'est pas null, par exemple juste après un test :
    if (texte != null) { print(texte!.length); }
     Dans le doute, mieux vaut utiliser ?. ou ??. */

}