import 'dart:io';
import 'dart:math';

void main() {
  bool isFound = false;
  //1.Génération : Le programme choisit au hasard un entier secret entre **1** et **100** (bornes incluses).
  Random aleatoire = Random();
  int nbrToFound = aleatoire.nextInt(100);

  print('\n***Bienvenue dans le jeu du Nombre Mystère !***\n');
  print("Choisissez un nombre entre 1 et 100. Vous avez 7 essais.\n");

  //2. Boucle de jeu : L'utilisateur propose un nombre à chaque tour.
  for (int i = 1; i <= 7; i++) {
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
}
