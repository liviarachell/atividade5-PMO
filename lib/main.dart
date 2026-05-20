import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // tirar o banner do debug
      debugShowCheckedModeBanner: false,

      // titulo 'To Do MinimaList'
      title: 'To Do MinimaList',

      // identidade visual
      theme: ThemeData(
        // utilizar material3
        useMaterial3: true,

        // esquema de cores
        colorScheme: ColorScheme.fromSeed(
          // cor semente: 00BFA5
          seedColor: const Color(0xFF00BFA5),

          // brilho: claro
          brightness: Brightness.light,
        ),

        appBarTheme: const AppBarTheme(
          // titulo centralizado: falso
          centerTitle: false,

          // elevação: 0
          elevation: 0,

          // cor de fundo: 00BFA5
          backgroundColor: Color(0xFF00BFA5),

          // cor da frente: branco
          foregroundColor: Colors.white,

          titleTextStyle: TextStyle(
            // família da fonte: helvetica
            fontFamily: 'Helvetica',

            // tamanho da fonte: 22
            fontSize: 22,

            // grossura: negrito
            fontWeight: FontWeight.bold,

            // cor: branca
            color: Colors.white,
          ),
        ),

        cardTheme: CardThemeData(
          // elevação: 2
          elevation: 2,

          shape: RoundedRectangleBorder(
            // raio da borda circular: tamanho 12
            borderRadius: BorderRadius.circular(12),
          ),

          // margem: simétrica horizontal 16 e vertical 6
          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
        ),
      ),

      home: const TarefaScreen(),
    );
  }
}

// POO - Programação Orientada a Objetos
class Tarefa {
  final String id;
  String titulo;
  bool concluida;

  Tarefa({required this.id, required this.titulo, this.concluida = false});
}

class TarefaScreen extends StatefulWidget {
  const TarefaScreen({super.key});

  @override
  State<TarefaScreen> createState() => _TarefaScreen();
}

class _TarefaScreen extends State<TarefaScreen> {
  final List<Tarefa> _tarefas = [
    Tarefa(id: '1', titulo: 'Comprar pão, leite e ovo'),
    Tarefa(id: '2', titulo: 'Responder e-mails do trabalho', concluida: true),
    Tarefa(id: '3', titulo: 'Acadêmia às 18h'),
  ];

  final TextEditingController _controller = TextEditingController();

  // método: abre um painel por cima da tela principal
  void _abrirBottomSheet() {
    showModalBottomSheet(
      // contexto da tela atual
      context: context,

      // permite subir com o teclado: verdadeiro
      isScrollControlled: true,

      shape: const RoundedRectangleBorder(
        // raio da borda: vertical, topo com raio circular 20
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),

      builder: (context) {
        return Padding(
          padding: EdgeInsets.only(
            // esquerda: 24
            left: 24,

            // direita: 24
            right: 24,

            // topo: 24
            top: 24,

            // baixo: altura do teclado virtual + 24
            bottom: MediaQuery.of(context).viewInsets.bottom + 24,
          ),

          child: Column(
            // tamanho do eixo principal: mínimo
            mainAxisSize: MainAxisSize.min,

            // alinhamento cruzado: esticar
            crossAxisAlignment: CrossAxisAlignment.stretch,

            children: [
              Center(
                child: Container(
                  // largura: 40
                  width: 40,

                  // altura: 4
                  height: 4,

                  // margem inferior: 20
                  margin: const EdgeInsets.only(bottom: 20),

                  decoration: BoxDecoration(
                    // cor: cinza
                    color: Colors.grey,

                    // raio da borda circular: 2
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),

              const Text(
                // texto: 'Nova tarefa'
                'Nova tarefa',

                style: TextStyle(
                  // tamanho da fonte: 18
                  fontSize: 18,

                  // grossura: negrito
                  fontWeight: FontWeight.bold,

                  // cor: 2D2D2D
                  color: Color(0xFF2D2D2D),
                ),
              ),

              // espaçador de altura 16
              const SizedBox(height: 16),

              TextField(
                // controller: _controller
                controller: _controller,

                // foco automático: verdadeiro
                autofocus: true,

                // capitalização: por sentença
                textCapitalization: TextCapitalization.sentences,

                decoration: InputDecoration(
                  // texto de dica: 'O que precisa ser feito?'
                  hintText: 'O que precisa ser feito?',

                  // preenchido: verdadeiro
                  filled: true,

                  // cor de preenchimento: F5F5F5
                  fillColor: const Color(0xFFF5F5F5),

                  border: OutlineInputBorder(
                    // raio da borda circular: 12
                    borderRadius: BorderRadius.circular(12),

                    // lado da borda: nenhum
                    borderSide: BorderSide.none,
                  ),

                  focusedBorder: OutlineInputBorder(
                    // raio da borda circular: 12
                    borderRadius: BorderRadius.circular(12),

                    // lado da borda: cor 00BFA5, largura 2
                    borderSide: const BorderSide(
                      color: Color(0xFF00BFA5),
                      width: 2,
                    ),
                  ),
                ),

                // ao submeter: chamar _adicionarTarefa
                onSubmitted: (_) => _adicionarTarefa(),
              ),

              // espaçador de altura 16
              const SizedBox(height: 16),

              ElevatedButton(
                // ao pressionar: chamar _adicionarTarefa
                onPressed: _adicionarTarefa,

                style: ElevatedButton.styleFrom(
                  // cor de fundo: 00BFA5
                  backgroundColor: const Color(0xFF00BFA5),

                  // cor da frente: branco
                  foregroundColor: Colors.white,

                  // padding: simétrico vertical 16
                  padding: const EdgeInsets.symmetric(vertical: 16),

                  shape: RoundedRectangleBorder(
                    // raio da borda circular: 12
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),

                child: const Text(
                  // texto: 'Adicionar'
                  'Adicionar',

                  style: TextStyle(
                    // tamanho da fonte: 16
                    fontSize: 16,

                    // grossura: negrito
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  // método: adiciona a tarefa na lista
  void _adicionarTarefa() {
    final texto = _controller.text.trim();
    if (texto.isEmpty) return;

    setState(() {
      _tarefas.add(
        Tarefa(
          // id: timestamp atual em milissegundos como String
          id: DateTime.now().millisecondsSinceEpoch.toString(),

          // titulo: texto digitado
          titulo: texto,
        ),
      );
    });

    // limpar o controller
    _controller.clear();

    // fechar o BottomSheet
    Navigator.pop(context);
  }

  // método: alterna o status da tarefa pelo ID
  void _alternarStatus(String id) {
    setState(() {
      // encontrar a tarefa cujo id seja igual ao parâmetro
      final tarefa = _tarefas.firstWhere((t) => t.id == id);

      // inverter o valor de concluida
      tarefa.concluida = !tarefa.concluida;
    });
  }

  // método: deleta a tarefa pelo ID
  void _deletarTarefa(String id) {
    // encontrar o índice da tarefa na lista
    final index = _tarefas.indexWhere((t) => t.id == id);

    // guardar a tarefa removida em uma variável
    final tarefaRemovida = _tarefas[index];

    setState(() {
      // remover o item da lista pelo índice
      _tarefas.removeAt(index);
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('"${tarefaRemovida.titulo}" removida'),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  // Widget build — estrutura visual da página
  @override
  Widget build(BuildContext context) {
    final pendentes = _tarefas.where((t) => !t.concluida).length;

    return Scaffold(
      // cor de fundo: F2F2F2
      backgroundColor: const Color(0xFFF2F2F2),

      appBar: AppBar(
        // título: '2Do MinimaList'
        title: const Text('2Do MinimaList'),

        actions: [
          Padding(
            // padding: somente direita 16
            padding: const EdgeInsets.only(right: 16),

            child: Center(
              child: Text(
                // texto: quantidade de tarefas não concluídas + ' pendentes'
                '$pendentes pendentes',

                style: TextStyle(
                  // cor: branco com 70% de opacidade
                  color: Colors.white.withOpacity(0.7),

                  // tamanho da fonte: 13
                  fontSize: 13,
                ),
              ),
            ),
          ),
        ],
      ),

      body: ListView.builder(
        // padding: somente bottom 80 e top 12
        padding: const EdgeInsets.only(bottom: 80, top: 12),
        // quantidade de itens: tamanho da lista _tarefas
        itemCount: _tarefas.length,

        itemBuilder: (context, index) {
          // variável local: tarefa atual pelo índice
          final tarefa = _tarefas[index];
          return Dismissible(
            // chave única
            key: Key(tarefa.id),

            // direção: somente fim para início (direita para esquerda)
            direction: DismissDirection.endToStart,
            // ao dispensar: chamar _deletarTarefa com o id da tarefa
            onDismissed: (_) => _deletarTarefa(tarefa.id),

            child: Card(
              child: GestureDetector(
                // ao pressionar longo: (deixar vazio por enquanto)
                onLongPress: () {},
                child: ListTile(
                  // padding: simétrico horizontal 16 e vertical 8
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),

                  leading: Checkbox(
                    // valor: se a tarefa está concluída
                    value: tarefa.concluida,
                    // cor ativa: 00BFA5
                    activeColor: const Color(0xFF00BFA5),
                    shape: RoundedRectangleBorder(
                      // raio da borda circular: 4
                      borderRadius: BorderRadius.circular(4),
                    ),
                    // ao mudar: chamar _alternarStatus com id da tarefa
                    onChanged: (_) => _alternarStatus(tarefa.id),
                  ),

                  title: Text(
                    // texto: titulo da tarefa
                    tarefa.titulo,
                    style: TextStyle(
                      // tamanho da fonte: 15
                      fontSize: 15,
                      // grossura: w500
                      fontWeight: FontWeight.w500,
                      // decoração: riscado se concluída, nenhum se pendente
                      decoration: tarefa.concluida
                          ? TextDecoration.lineThrough
                          : TextDecoration.none,

                      // cor: cinza se concluída, 2D2D2D se pendente
                      color: tarefa.concluida
                          ? Colors.grey
                          : const Color(0xFF2D2D2D),
                    ),
                  ),
                  subtitle: Text(
                    // texto: 'Concluída' se concluída, 'Pendente' se não
                    tarefa.concluida ? 'Concluída' : 'Pendente',
                    style: TextStyle(
                      // tamanho da fonte: 12
                      fontSize: 12,
                      // cor: 00BFA5 se concluída, cinza se pendente
                      color: tarefa.concluida
                          ? const Color(0xFF00BFA5)
                          : Colors.grey,
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),

      floatingActionButton: FloatingActionButton.extended(
        // ao pressionar: chamar _abrirBottomSheet
        onPressed: _abrirBottomSheet,
        // cor de fundo: 00BFA5
        backgroundColor: const Color(0xFF00BFA5),
        // cor da frente: branco
        foregroundColor: Colors.white,
        // ícone: add
        icon: const Icon(Icons.add),
        // rótulo: 'Nova tarefa'
        label: const Text('Nova tarefa'),
      ),
    );
  }
}