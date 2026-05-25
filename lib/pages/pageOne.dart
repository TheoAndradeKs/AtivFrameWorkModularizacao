import 'package:flutter/material.dart';
import '../widgets/botao.dart'; 
class TeladDesign extends StatefulWidget {
  @override
  State<TeladDesign> createState() => _TeladDesignState();
}

class _TeladDesignState extends State<TeladDesign> {
  String mensagemFeedback = '';
  Color corFeedback = Colors.black;
  IconData? iconeFeedback;

  final String pergunta = 'Escolha uma opção';
  
  final List<String> respostas = ['Perfil', 'Configurações', 'Favoritos', 'Mensagens', 'Ajuda'];

  void verificarResposta(String respostaEscolhida) {
    print('Opção selecionada: $respostaEscolhida');

    setState(() {
      mensagemFeedback = 'Você clicou em: $respostaEscolhida';
      
      if (respostaEscolhida == 'Perfil') {
        corFeedback = Colors.blue;
        iconeFeedback = Icons.person;
      } else if (respostaEscolhida == 'Configurações') {
        corFeedback = Colors.orange;
        iconeFeedback = Icons.settings;
      } else if (respostaEscolhida == 'Favoritos') {
        corFeedback = Colors.pink;
        iconeFeedback = Icons.favorite;
      } else if (respostaEscolhida == 'Mensagens') {
        corFeedback = Colors.purple;
        iconeFeedback = Icons.chat;
      } else if (respostaEscolhida == 'Ajuda') {
        corFeedback = Colors.teal;
        iconeFeedback = Icons.help;
      } else {
        corFeedback = Colors.black;
        iconeFeedback = null;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final cores = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Menu de Opções',
          style: TextStyle(
            fontSize: 30,
            fontWeight: FontWeight.bold,
            color: Colors.white,
            letterSpacing: 2,
          ),
        ),
        backgroundColor: cores.secondary,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            TextosPergunta(pergunta),
            
            // Área que exibe o ícone e o texto do botão clicado
            if (mensagemFeedback.isNotEmpty)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 20.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    if (iconeFeedback != null)
                      Icon(
                        iconeFeedback,
                        color: corFeedback,
                        size: 30, 
                      ),
                    const SizedBox(width: 10), 
                    Text(
                      mensagemFeedback,
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: corFeedback,
                      ),
                    ),
                  ],
                ),
              ),

            // Botões que chamam a função passando o texto correspondente
            BotaoResposta(respostas[0], () => verificarResposta(respostas[0])),
            BotaoResposta(respostas[1], () => verificarResposta(respostas[1])),
            BotaoResposta(respostas[2], () => verificarResposta(respostas[2])),
            BotaoResposta(respostas[3], () => verificarResposta(respostas[3])),
            BotaoResposta(respostas[4], () => verificarResposta(respostas[4])),
            const SizedBox(height: 50),
          ],
        ),
      ),
    );
  }
}
