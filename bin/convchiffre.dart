import 'dart:io';

class Convchiffre {

  // Fonction pour convertir Arabe en Romain(arabeRomain)
  String arabeRomain(int nombre) {

    if (nombre <= 0 || nombre > 3999) {
      throw ArgumentError("Nombre invalide!!!, le nombre que vous tapez doit se situer entre 1 et 3999");
    }

    final valeurs = {
      1000: 'M',
      900: 'CM',
      500: 'D',
      400: 'CD',
      100: 'C',
      90: 'XC',
      50: 'L',
      40: 'XL',
      10: 'X',
      9: 'IX',
      5: 'V',
      4: 'IV',
      1: 'I',
    };

    String resultat = "";

    valeurs.forEach((valeur, symbole) {
      while (nombre >= valeur) {
        resultat += symbole;
        nombre -= valeur;
      }
    });

    return resultat;
  }

  // Fonction pour convertir Romain en Arabe(romainArabe)
  int romainArabe(String nbromain) {

    final valeurs = {
      'M':1000,
      'CM':900,
      'D':500,
      'CD':400,
      'C':100,
      'XC':90,
      'L':50,
      'XL':40,
      'X':10,
      'XI':9,
      'V':5,
      'I':1,
    };

    int total = 0;
    int precedent = 0;

    for (int i = nbromain.length - 1; i >= 0; i--) {

      int valeur = valeurs[nbromain[i]] ?? 0;

      if (valeur < precedent) {
        total -= valeur;
      } else {
        total += valeur;
        precedent = valeur;
      }
    }

    return total;
  }
}

void main() {

  Convchiffre conv = Convchiffre();

  print("Tapez un nombre arabe ou romain : ");
  String saisie = stdin.readLineSync()!;

  // Verification 
  int? nombre = int.tryParse(saisie);

  if (nombre != null) {
    print("Résultat : ${conv.arabeRomain(nombre)}");
  } else {
    print("Résultat : ${conv.romainArabe(saisie.toUpperCase())}");
  }
}