import 'package:flutter/material.dart';

//build methode qui construit les widgets
class PageAccueil extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      //Scaffold definit le widget de base
      appBar: AppBar(
        leading: Icon(Icons.search),
        actions: [
          IconButton(
            color: Colors.white,
            onPressed: () {
              //Toutes les actions du bouton
              debugPrint("Navigation vers la page de profil");
              Navigator.pushNamed(context, '/page-profil');
            },
            icon: Icon(Icons.person, color: Colors.white),
            tooltip: "Voir la page de profil",
          ),
          IconButton(
            onPressed: () {
              debugPrint("Navigation vers la page de parametre");
              Navigator.pushNamed(context, "/page-parametre");
            },
            icon: Icon(Icons.settings, color: Colors.white),
            tooltip: "Page parametre",
          ),
          IconButton(
            tooltip: "Acceder a la page de compteur",
            onPressed: () {
              debugPrint("Navigation vers la page de compteur");
              Navigator.pushNamed(context, '/page-compteur');
            },
            icon: Icon(Icons.countertops),
          ),
        ],
        backgroundColor: Colors.deepOrangeAccent,
        foregroundColor: Colors.white,
        title: const Text("Accueil"),
      ),
      body: Center(
        child: SingleChildScrollView(
          scrollDirection: Axis.vertical,
          child: Container(
            width: double.infinity,
            child: Column(
              spacing: 20,
              mainAxisAlignment:
                  MainAxisAlignment.center, //alignemet selon laxe principale
              children: [
                const Text("Bienvenue sur l'application!"),
                Container(width: 200, height: 200, color: Colors.blue),
                Text("Cette application est fonctionnelle"),
                Container(
                  width: 200,
                  height: 800,
                  margin: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.black),
                    color: Colors.green.shade900,
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                //Ajout d'une image locale
                Image.asset(
                  "assets/images/logo-esmt.jpg",
                  width: 200,
                  height: 200,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
