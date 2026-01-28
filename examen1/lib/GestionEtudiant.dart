import 'package:flutter/material.dart';
import 'Etudiant.dart';

class GestionEtudiant extends StatefulWidget {
  const GestionEtudiant({super.key});

  @override
  State<GestionEtudiant> createState() => _GestionEtudiantState();
}

class _GestionEtudiantState extends State<GestionEtudiant> {
  List<Etudiant> etudiants = [];

  TextEditingController numCtrl = TextEditingController();
  TextEditingController nomCtrl = TextEditingController();
  TextEditingController prenomCtrl = TextEditingController();
  TextEditingController classeCtrl = TextEditingController();
  TextEditingController noteCtrl = TextEditingController();
  TextEditingController rechercheCtrl = TextEditingController();

  void ajouterEtudiant() {
    setState(() {
      etudiants.add(Etudiant(
        numero: int.parse(numCtrl.text),
        nom: nomCtrl.text,
        prenom: prenomCtrl.text,
        classe: classeCtrl.text,
        note: double.parse(noteCtrl.text),
      ));
    });
  }

  double moyenne() {
    if (etudiants.isEmpty) return 0;
    double somme = 0;
    for (var e in etudiants) {
      somme += e.note;
    }
    return somme / etudiants.length;
  }

  double meilleureNote() {
    if (etudiants.isEmpty) return 0;
    double max = etudiants[0].note;
    for (var e in etudiants) {
      if (e.note > max) {
        max = e.note;
      }
    }
    return max;
  }

  double plusFaibleNote() {
    if (etudiants.isEmpty) return 0;
    double min = etudiants[0].note;
    for (var e in etudiants) {
      if (e.note < min) {
        min = e.note;
      }
    }
    return min;
  }

  Etudiant? rechercher(String mot) {
    for (var e in etudiants) {
      if (e.nom.toLowerCase() == mot.toLowerCase() ||
          e.numero.toString() == mot) {
        return e;
      }
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Gestion des étudiants")),
      body: Column(
        children: [
          TextField(controller: numCtrl, decoration: InputDecoration(labelText: "Numéro")),
          TextField(controller: nomCtrl, decoration: InputDecoration(labelText: "Nom")),
          TextField(controller: prenomCtrl, decoration: InputDecoration(labelText: "Prénom")),
          TextField(controller: classeCtrl, decoration: InputDecoration(labelText: "Classe")),
          TextField(controller: noteCtrl, decoration: InputDecoration(labelText: "Note /20")),
          ElevatedButton(onPressed: ajouterEtudiant, child: Text("Ajouter")),

          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text("Moyenne: ${moyenne().toStringAsFixed(2)} | Max: ${meilleureNote()} | Min: ${plusFaibleNote()}"),
          ),

          TextField(controller: rechercheCtrl, decoration: InputDecoration(labelText: "Rechercher nom ou numéro")),
          ElevatedButton(
            onPressed: () {
              Etudiant? e = rechercher(rechercheCtrl.text);
              if (e != null) {
                showDialog(
                  context: context,
                  builder: (_) => AlertDialog(
                    title: Text("Résultat"),
                    content: Text("${e.nom} ${e.prenom} - ${e.note}/20"),
                  ),
                );
              }
            },
            child: Text("Rechercher"),
          ),

          Expanded(
            child: ListView.builder(
              itemCount: etudiants.length,
              itemBuilder: (context, index) {
                return GestureDetector(
                  onDoubleTap: () {
                    setState(() {
                      etudiants.removeAt(index);
                    });
                  },
                  child: ListTile(
                    title: Text("${etudiants[index].nom} ${etudiants[index].prenom}"),
                    subtitle: Text("Classe: ${etudiants[index].classe} - Note: ${etudiants[index].note}/20"),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
