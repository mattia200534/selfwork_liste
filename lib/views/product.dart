import 'package:flutter/material.dart';

class Product extends StatelessWidget {
  Product({super.key});
  /* final List<String> prodotti = [
    "Xbox",
    "PS",
    "PC",
    "Nintendo switch",
    "Steam Deck",
  ];*/

  /*ARRAY DI ARRAY
  final List<List<String>> prodotti = [
    ['Laptop', '999€', "https://picsum.photos/200"],
    ['Smartphone', '599€', "https://picsum.photos/200"],
    ['Tablet', '399€', "https://picsum.photos/200"],
  ];*/

  //MAP PER I PRODOTTI
  final List<Map<String, String>> prodotti = [
    {
      'nome': 'Laptop',
      'prezzo': '999€',
      'immagine': "https://picsum.photos/200",
    },
    {
      'nome': 'Smartphone',
      'prezzo': '599€',
      'immagine': "https://picsum.photos/200",
    },
    {
      'nome': 'Tablet',
      'prezzo': '399€',
      'immagine': "https://picsum.photos/200",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Expanded(
          child: ListView.builder(
            itemCount: prodotti.length,
            itemBuilder: (context, index) {
              return Card.filled(
                child: Column(
                  children: [
                    Image.network(prodotti[index]['immagine']!),
                    Text(
                      prodotti[index]['nome']!,
                    ), //con ! assicuriamo ci sia il valore con ?? no e inseriamo una striga
                    //che sostituisce la parte mancante per esempio "Nome del prodotto mancante"
                    Text(prodotti[index]['prezzo']!),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
