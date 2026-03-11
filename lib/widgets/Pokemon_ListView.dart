import 'package:flutter/material.dart';
import 'package:pokedex/models/pokemon_model.dart';

class PokemonCard extends StatelessWidget {
  final Pokemon pokemon;

  const PokemonCard({super.key, required this.pokemon});

  String _extractId(String url) {
    return url.split('/').where((s) => s.isNotEmpty).last;
  }

  @override
  Widget build(BuildContext context) {
    final id = _extractId(pokemon.url);
    final imageUrl =
        'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/$id.png';

    return Card(
      child: ListTile(
        leading: Image.network(
          imageUrl,
          width: 50,
          height: 50,
        ),
        title: Text(
          pokemon.name[0].toUpperCase() + pokemon.name.substring(1),
        ),
        subtitle: Text('ID: $id'),
      ),
    );
  }
}
