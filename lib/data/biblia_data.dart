import '../models/versiculo.dart';
import 'joao_1.dart';

/// Repositório central dos dados bíblicos.
/// Para adicionar um novo capítulo:
///   1. Crie o arquivo `lib/data/livro_capitulo.dart` com uma `const List<Versiculo>`
///   2. Importe aqui e registre no mapa abaixo.
class BibliaData {
  static final Map<String, Map<int, List<Versiculo>>> dados = {
    'João': {
      1: joao1,
    },
  };
}
