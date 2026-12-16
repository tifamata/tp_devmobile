import 'package:flutter/material.dart';
import 'package:tp_devmobile/pages/page_404.dart';
import 'package:tp_devmobile/pages/page_accueil.dart';
import 'package:tp_devmobile/pages/page_compteur.dart';
import 'package:tp_devmobile/pages/page_parametre.dart';
import 'package:tp_devmobile/pages/page_profil.dart';

void main() {
  runApp(const MonApplicationDeTest()); //runApp permet de lancer lappli
}

class MonApplicationDeTest extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) /* build permet de construire le widget*/ {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "INGC2 - TP DevMobile",
      home: PageAccueil(),
      onUnknownRoute: (settings) {
        return MaterialPageRoute(builder: (context) => Page404());
      },
      routes: {
        '/oulimata': (context) => PageAccueil(),
        '/page-profil': (context) => PageProfile(),
        '/page-parametre': (context) => PageParametre(),
        '/page-compteur': (context) => PageCompteur(),
      },
    );
  }
}
