import 'dart:io';
import 'dart:math';

void effacerTerminal() {
  stdout.write('\x1B[2J\x1B[0;0H');
}

void main() {
  bool isFound = false;
  String answer;
  int intervalRight = 0;
  int nbrTry = 0;
  int nbrToFound = 0;

  //1.Génération : Le programme choisit au hasard un entier secret entre **1** et **100** (bornes incluses).
  Random aleatoire = Random();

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
    effacerTerminal();

    switch (choix) {
      case 1:
        intervalRight = 50;
        nbrTry = 8;
        nbrToFound = aleatoire.nextInt(intervalRight);
        break;

      case 2:
        intervalRight = 100;
        nbrTry = 7;
        nbrToFound = aleatoire.nextInt(intervalRight);
        break;

      case 3:
        intervalRight = 500;
        nbrTry = 10;
        nbrToFound = aleatoire.nextInt(intervalRight);
        break;

      default:
        print('Oops, erreur !');
        break;
    }

    print(
      "Choisissez un nombre entre 1 et $intervalRight. Vous avez $nbrTry essais.\n",
    );

    //2. Boucle de jeu : L'utilisateur propose un nombre à chaque tour.
    for (int i = 1; i <= nbrTry; i++) {
      stdout.write('Essaie $i - Entrer le nombre: ');
      int nbr = int.parse(stdin.readLineSync()!);
      var valueType = nbr.runtimeType.toString();

      while (nbr < 1 || nbr > intervalRight && valueType != 'String') {
        stdout.write(
          'Alerte !! Choisissez un nombre entre 1 et $intervalRight: ',
        );
        nbr = int.parse(stdin.readLineSync()!);
      }
      effacerTerminal();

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

    stdout.write('Nouvelle partie ? (o/n): ');
    answer = (stdin.readLineSync() ?? '').trim().toLowerCase();
    print('\n');
    effacerTerminal();
  } while (answer == 'o' || answer == 'oui');

  print('Merci d\'avoir joué !');
}
