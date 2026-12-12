import 'dart:io';
import 'dart:math';

int intervalLeft = 0;
int intervalRight = 0;
int nbrTry = 0;
void main() {
  bool isFound = false;
  String answer;

  //1.Génération : Le programme choisit au hasard un entier secret entre **1** et **100** (bornes incluses).
  Random aleatoire = Random();
  int nbrToFound = aleatoire.nextInt(100);

  do {
    print('\n***Bienvenue dans le jeu du Nombre Mystère !***\n');
    print('''
Tapez 1. Facile : entre 1 et 50 (8 essais)
Tapez 2. Moyen : entre 1 et 100 (7 essais)
Tapez 3. Difficile : entre 1 et 500 (10 essais)
''');
    stdout.write("Veuillez choisir le niveau de difficulté: ");
    int choix = int.parse(stdin.readLineSync()!);
    print('\n');

    switch (choix) {
      case 1:
        intervalLeft = 1;
        intervalRight = 50;
        nbrTry = 8;
        break;

      case 2:
        intervalLeft = 1;
        intervalRight = 100;
        nbrTry = 7;

        break;

      case 3:
        intervalLeft = 1;
        intervalRight = 500;
        nbrTry = 10;

        break;

      default:
        print('Oops, erreur !');
        break;
    }

    print(
      "Choisissez un nombre entre $intervalLeft et $intervalRight. Vous avez 7 essais.\n",
    );

    //2. Boucle de jeu : L'utilisateur propose un nombre à chaque tour.
    for (int i = 1; i <= nbrTry; i++) {
      stdout.write('Essaie $i - Entrer le nombre: ');
      int nbr = int.parse(stdin.readLineSync()!);
      var valueType = nbr.runtimeType.toString();

      while (nbr < 1 || nbr > 100 && valueType != 'String') {
        stdout.write('Alerte !! Choisissez un nombre entre 1 et 100: ');
        nbr = int.parse(stdin.readLineSync()!);
      }

      /**
     *  3. **Indices :** À chaque proposition incorrecte, le programme affiche :
     * "C'est plus grand !" si le nombre secret est supérieur à la proposition ;
     * "C'est plus petit !" si le nombre secret est inférieur à la proposition. 
     */
      if (nbr < nbrToFound) {
        print('\n');
        print("C'est plus grand ");
      } else if (nbr > nbrToFound) {
        print('\n');
        print("C'est plus petit !");
      }

      /**
     * 4.Conditions de fin :
     * Victoire : L'utilisateur trouve le nombre exact. 
     * Afficher un message de félicitations ainsi que le nombre de tentatives effectuées.
*/
      if (nbr == nbrToFound) {
        print('\n');
        print('*********************************************');
        print('* Bravo ! Vous avez trouvé en $i essai(s) ! *');
        print('********************************************');
        isFound = true;
        break;
      }
    }

    //*Défaite : L'utilisateur n'a pas trouvé en 7 essais maximum. Afficher le nombre secret à la fin.
    if (isFound == false) {
      print('Défaite !\n L\'utilisateur n\'a pas trouvé le nombre secret ');
      print(isFound);
      print('Le nombre secret était $nbrToFound');
    }

    stdout.write('Nouvelle partie ? (o/n)');
    answer = (stdin.readLineSync() ?? '').trim().toLowerCase();
  } while (answer == 'o' || answer == 'oui');
}
