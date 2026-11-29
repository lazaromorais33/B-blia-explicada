import 'package:flutter/material.dart';
import '../data/biblia_data.dart';
import 'capitulo_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final livros = BibliaData.dados.keys.toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Bíblia Explicada'),
        centerTitle: true,
      ),
      body: ListView.builder(
        itemCount: livros.length,
        itemBuilder: (context, i) {
          final livro = livros[i];
          final capitulos = BibliaData.dados[livro]!.keys.toList()
            ..sort();

          return ExpansionTile(
            leading: const Icon(Icons.menu_book),
            title: Text(livro, style: const TextStyle(fontWeight: FontWeight.w600)),
            children: capitulos.map((cap) {
              return ListTile(
                contentPadding: const EdgeInsets.only(left: 56, right: 16),
                title: Text('Capítulo $cap'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => CapituloScreen(livro: livro, capitulo: cap),
                  ),
                ),
              );
            }).toList(),
          );
        },
      ),
    );
  }
}
