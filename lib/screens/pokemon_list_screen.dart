import 'package:flutter/material.dart';
import '../services/api_service.dart';
import '../models/pokemon_model.dart';
import '../widgets/pokemon_tile.dart';

class PokemonListScreen extends StatelessWidget {
  final ApiService apiService = ApiService();

  PokemonListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Pokédex"), centerTitle: true),

      body: FutureBuilder<List<Pokemon>>(
        future: apiService.fetchPokemons(),

        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return const Center(child: Text("Error al cargar Pokémon"));
          }

          final pokemons = snapshot.data!;

          return ListView.builder(
            itemCount: pokemons.length,
            itemBuilder: (context, index) {
              return PokemonCard(pokemon: pokemons[index]);
            },
          );
        },
      ),
    );
  }
}
