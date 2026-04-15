import 'package:flutter_riverpod/flutter_riverpod.dart';

// ─────────────────────────────────────────
// Modelo de Tarefa
// ─────────────────────────────────────────
class Tarefa {
  final int id;
  final String titulo;
  final bool concluida;

  Tarefa({
    required this.id,
    required this.titulo,
    this.concluida = false,
  });

  Tarefa copyWith({bool? concluida}) {
    return Tarefa(
      id: id,
      titulo: titulo,
      concluida: concluida ?? this.concluida,
    );
  }
}

// ─────────────────────────────────────────
// Notifier — gerencia a lista de tarefas
// ─────────────────────────────────────────
class TarefaNotifier extends StateNotifier<List<Tarefa>> {
  TarefaNotifier() : super([]);

  int _proximoId = 1;

  void adicionar(String titulo) {
    if (titulo.trim().isEmpty) return;
    state = [...state, Tarefa(id: _proximoId++, titulo: titulo.trim())];
  }

  void alternarConclusao(int id) {
    state = state.map((t) {
      return t.id == id ? t.copyWith(concluida: !t.concluida) : t;
    }).toList();
  }

  void remover(int id) {
    state = state.where((t) => t.id != id).toList();
  }
}

// ─────────────────────────────────────────
// Provider global
// ─────────────────────────────────────────
final tarefaProvider = StateNotifierProvider<TarefaNotifier, List<Tarefa>>(
  (ref) => TarefaNotifier(),
);
