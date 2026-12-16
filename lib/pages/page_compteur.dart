import 'package:flutter/material.dart';

class PageCompteur extends StatefulWidget {
  PageCompteur({super.key});

  //Variable pour stocker la valeur du compteur
  int _compteur = 0;

  @override
  State<PageCompteur> createState() => _PageCompteurState();
}

class _PageCompteurState extends State<PageCompteur> {
  @override
  Widget build(BuildContext context) {
    debugPrint("Lancement de la methode build");
    return Scaffold(
      appBar: AppBar(
        title: Text("Page compteur"),
        backgroundColor: Colors.red.shade900,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: Center(
        child: Container(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("Compteur", style: TextStyle(fontSize: 30)),
              SizedBox(height: 20),
              Text("${widget._compteur}", style: TextStyle(fontSize: 50)),
            ],
          ),
        ),
      ),

      floatingActionButton: FloatingActionButton(
        tooltip: "Incrementer le compteur",
        onPressed: () {
          debugPrint("Incrementation du compteur");
          widget._compteur++;
          //Declenchement de la reconstruction de l'interface utilisateur(pour que quand on incremente ca saffiche sur la page quon a cree)
          setState(() {});//pour changer letat mm pour les QR code 
          debugPrint("Valeur du compteur: ${widget._compteur}");
        },
        backgroundColor: Colors.red.shade900,
        child: Icon(Icons.add, color: Colors.white),
      ),
    );
  }
}
