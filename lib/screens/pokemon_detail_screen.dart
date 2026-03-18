import 'package:flutter/material.dart';
import '../models/pokemon_model.dart';

class PokemonDetailScreen extends StatelessWidget {
  final Pokemon pokemon;

  const PokemonDetailScreen({super.key, required this.pokemon});

  @override
  Widget build(BuildContext context) {
    String imageUrl =
        "https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/${pokemon.id}.png";

    return Scaffold(
      appBar: AppBar(title: Text(pokemon.name.toUpperCase())),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.network(imageUrl, width: 200, height: 200),

            const SizedBox(height: 20),

            Text(
              pokemon.name.toUpperCase(),
              style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 10),

            Text("ID: ${pokemon.id}", style: const TextStyle(fontSize: 18)),
          ],
        ),
      ),
    );
  }
}
