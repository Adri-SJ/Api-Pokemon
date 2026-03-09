import 'package:flutter/material.dart';
import '../models/pokemon_model.dart';
import '../screens/pokemon_detail_screen.dart';

class PokemonTile extends StatelessWidget {

  final Pokemon pokemon;

  const PokemonTile({super.key, required this.pokemon});

  @override
  Widget build(BuildContext context) {

    String imageUrl =
        "https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/${pokemon.id}.png";

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),

      child: ListTile(

        leading: Image.network(imageUrl),

        title: Text(
          pokemon.name.toUpperCase(),
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),

        subtitle: Text("ID: ${pokemon.id}"),

        trailing: const Icon(Icons.arrow_forward),

        onTap: () {

          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => PokemonDetailScreen(
                pokemon: pokemon,
              ),
            ),
          );

        },
      ),
    );
  }
}