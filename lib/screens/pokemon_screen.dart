import 'package:flutter/material.dart';
import 'package:pokedex/models/pokemon_model.dart';
import 'package:pokedex/services/api_service.dart';

class PokemonScreen extends StatefulWidget {
  const PokemonScreen({super.key});

  @override
  State<PokemonScreen> createState() => _PokemonScreenState();
}

class _PokemonScreenState extends State<PokemonScreen> {
  late Future<List<Pokemon>> _futurePokemon;

  @override
  void initState() {
    super.initState();
    _futurePokemon = ApiService().fetchPokemon();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Pokédex')),
      body: FutureBuilder<List<Pokemon>>(
        future: _futurePokemon,
        builder: (context, snapshot) {
          // Estado 1: Cargando
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          // Estado 2: Error
          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }

          // Estado 3: Éxito
          final pokemonList = snapshot.data!;

          return ListView.builder(
            itemCount: pokemonList.length,
            itemBuilder: (context, index) {
              final pokemon = pokemonList[index];

              final id = pokemon.url.split('/').where((s) => s.isNotEmpty).last;

              final imageUrl =
                  'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/$id.png';

              return ListTile(
                leading: Image.network(imageUrl, width: 50, height: 50),
                title: Text(
                  pokemon.name[0].toUpperCase() + pokemon.name.substring(1),
                ),
                subtitle: Text('ID: $id'),
              );
            },
          );
        },
      ),
    );
  }
}
