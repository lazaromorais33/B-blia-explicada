import 'package:flutter/material.dart';
import '../data/biblia_data.dart';

class CapituloScreen extends StatelessWidget {
  final String livro;
  final int capitulo;

  const CapituloScreen({
    super.key,
    required this.livro,
    required this.capitulo,
  });

  @override
  Widget build(BuildContext context) {
    final versiculos = BibliaData.dados[livro]![capitulo]!;

    return Scaffold(
      appBar: AppBar(
        title: Text('$livro $capitulo'),
        centerTitle: true,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: versiculos.length,
        itemBuilder: (context, i) {
          final v = versiculos[i];
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            elevation: 1,
            child: ExpansionTile(
              shape: const Border(),
              title: Text(
                '${v.numero}. ${v.texto}',
                style: const TextStyle(fontSize: 16, height: 1.4),
              ),
              childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
              expandedCrossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Theme.of(context)
                        .colorScheme
                        .primaryContainer
                        .withOpacity(0.4),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    v.explicacao,
                    style: TextStyle(
                      fontSize: 14,
                      height: 1.5,
                      color: Theme.of(context).colorScheme.onSurface,
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
