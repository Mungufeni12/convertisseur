import 'dart:io';

void main() {
  print("1 = Arabe → Romain");
  print("2 = Romain → Arabe");

  var choix = stdin.readLineSync();

  if (choix == "1") {
    print("Entre un nombre arabe (1 à 3999) :");
    int n = int.parse(stdin.readLineSync()!);

    if (n < 1 || n > 3999) {
      print("Erreur : le nombre doit être entre 1 et 3999.");
    } else {
      print(ar2ro(n));
    }
  } 
  else if (choix == "2") {
    print("Entre un nombre romain :");
    String s = stdin.readLineSync()!.toUpperCase();
    print(ro2ar(s));
  } 
  else {
    print("Choix invalide");
  }
}

String ar2ro(int n) {
  var m = {1000:"M",900:"CM",500:"D",400:"CD",100:"C",90:"XC",50:"L",40:"XL",10:"X",9:"IX",5:"V",4:"IV",1:"I"};
  var r = "";
  m.forEach((k,v){while(n>=k){r+=v;n-=k;}});
  return r;
}

int ro2ar(String s) {
  var m = {"I":1,"V":5,"X":10,"L":50,"C":100,"D":500,"M":1000};
  int t = 0;

  for (int i=0;i<s.length;i++){
    int a = m[s[i]] ?? 0;
    int b = i+1<s.length ? m[s[i+1]] ?? 0 : 0;
    t += a < b ? -a : a;
  }

  return t;
}