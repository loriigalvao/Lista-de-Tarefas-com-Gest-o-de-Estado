import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'tarefa_provider.dart';

void main() {
  runApp(
    const ProviderScope(
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Lista de Tarefas',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      home: const TelaPrincipal(),
    );
  }
}

// ─────────────────────────────────────────
// Tela Principal
// ─────────────────────────────────────────
class TelaPrincipal extends ConsumerWidget {
  const TelaPrincipal({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Lista de Tarefas'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: const Column(
        children: [
          CampoAdicionarTarefa(),
          Expanded(child: ListaTarefas()),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────
// Widget: Campo para adicionar tarefa
// ─────────────────────────────────────────
class CampoAdicionarTarefa extends ConsumerStatefulWidget {
  const CampoAdicionarTarefa({super.key});

  @override
  ConsumerState<CampoAdicionarTarefa> createState() =>
      _CampoAdicionarTarefaState();
}

class _CampoAdicionarTarefaState extends ConsumerState<CampoAdicionarTarefa> {
  final _controller = TextEditingController();

  void _adicionar() {
    ref.read(tarefaProvider.notifier).adicionar(_controller.text);
    _controller.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: _controller,
              decoration: const InputDecoration(
                hintText: 'Nova tarefa...',
                border: OutlineInputBorder(),
              ),
              onSubmitted: (_) => _adicionar(),
            ),
          ),
          const SizedBox(width: 12),
          ElevatedButton(
            onPressed: _adicionar,
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.indigo,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            ),
            child: const Text('Adicionar'),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────
// Widget: Lista de tarefas
// ─────────────────────────────────────────
class ListaTarefas extends ConsumerWidget {
  const ListaTarefas({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tarefas = ref.watch(tarefaProvider);

    if (tarefas.isEmpty) {
      return const Center(
        child: Text(
          'Nenhuma tarefa ainda.\nAdicione uma acima!',
          textAlign: TextAlign.center,
          style: TextStyle(color: Colors.grey, fontSize: 16),
        ),
      );
    }

    return ListView.builder(
      itemCount: tarefas.length,
      itemBuilder: (context, index) {
        return ItemTarefa(tarefa: tarefas[index]);
      },
    );
  }
}

// ─────────────────────────────────────────
// Widget: Item individual da tarefa
// ─────────────────────────────────────────
class ItemTarefa extends ConsumerWidget {
  final Tarefa tarefa;

  const ItemTarefa({super.key, required this.tarefa});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return ListTile(
      leading: Checkbox(
        value: tarefa.concluida,
        activeColor: Colors.indigo,
        onChanged: (_) {
          ref.read(tarefaProvider.notifier).alternarConclusao(tarefa.id);
        },
      ),
      title: Text(
        tarefa.titulo,
        style: TextStyle(
          decoration: tarefa.concluida ? TextDecoration.lineThrough : null,
          color: tarefa.concluida ? Colors.grey : Colors.black,
        ),
      ),
      trailing: IconButton(
        icon: const Icon(Icons.delete, color: Colors.red),
        onPressed: () {
          ref.read(tarefaProvider.notifier).remover(tarefa.id);
        },
      ),
    );
  }
}
