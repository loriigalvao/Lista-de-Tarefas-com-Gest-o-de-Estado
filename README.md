# Trabalho 4 - Aplicação de Lista de Tarefas com Gestão de Estado

**Nome do Grupo:** Nome dos Integrantes

---

## Descrição da Aplicação

Aplicativo de lista de tarefas desenvolvido com **Flutter** e gerenciamento de estado utilizando **Riverpod**. Permite adicionar, visualizar, marcar como concluída e remover tarefas.

---

## Gestão de Estado com Riverpod

O Riverpod foi utilizado para gerenciar o estado da lista de tarefas de forma centralizada e separada da interface.

### Como funciona:

- **`Tarefa`** — classe modelo que representa uma tarefa, com `id`, `titulo` e `concluida`
- **`TarefaNotifier`** — estende `StateNotifier<List<Tarefa>>` e contém toda a lógica de negócio: adicionar, alternar conclusão e remover tarefas
- **`tarefaProvider`** — provider global que expõe o `TarefaNotifier` para os widgets

Os widgets utilizam `ref.watch(tarefaProvider)` para reagir automaticamente às mudanças na lista, e `ref.read(tarefaProvider.notifier)` para chamar as ações.

---

## Estrutura do Projeto

```
lista_tarefas/
├── lib/
│   ├── main.dart             ← interface e widgets
│   └── tarefa_provider.dart  ← modelo e gestão de estado
├── pubspec.yaml
└── README.md
```

### Widgets

| Widget                  | Descrição                                      |
|-------------------------|------------------------------------------------|
| `TelaPrincipal`         | Tela base com AppBar e estrutura da página     |
| `CampoAdicionarTarefa`  | Campo de texto e botão para adicionar tarefa   |
| `ListaTarefas`          | Lista todas as tarefas com `ListView.builder`  |
| `ItemTarefa`            | Item individual com checkbox e botão deletar   |

---

## Pré-requisitos

- Flutter SDK instalado: https://flutter.dev/docs/get-started/install
- Verificar instalação:

```bash
flutter doctor
```

---

## Como Executar

1. Clone o repositório:

```bash
git clone https://github.com/seu-usuario/lista-tarefas-flutter.git
cd lista-tarefas-flutter
```

2. Instale as dependências:

```bash
flutter pub get
```

3. Execute o aplicativo:

```bash
# Em dispositivo/emulador
flutter run

# No Chrome
flutter run -d chrome
```

---

## Funcionalidades

- ✅ Adicionar nova tarefa
- ✅ Visualizar lista de tarefas
- ✅ Marcar tarefa como concluída (riscada + cinza)
- ✅ Remover tarefa

---

## Tecnologias Utilizadas

- [Flutter](https://flutter.dev/)
- [Riverpod](https://riverpod.dev/)
- [Dart](https://dart.dev/)
