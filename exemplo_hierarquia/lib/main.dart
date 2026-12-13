import 'package:flutter/material.dart';

void main() {
  runApp(
    const MaterialApp(
      // DADO EXTERNO: O "tituloExterno" vem de fora da nossa árvore de controle
      home: Nivel1Pai(tituloExterno: 'App de Contagem'),
    ),
  );
}

// =====================================================================
// NÍVEL 1: O PAI (Dono do Estado)
// =====================================================================
class Nivel1Pai extends StatefulWidget {
  final String tituloExterno; // Dado que veio de fora (imutável)

  const Nivel1Pai({super.key, required this.tituloExterno});

  @override
  State<Nivel1Pai> createState() => _Nivel1PaiState();
}

class _Nivel1PaiState extends State<Nivel1Pai> {
  // ESTADO INTERNO: É o dado que vai mudar e causar a atualização da tela
  int _contador = 0;

  // MÉTODO QUE RECEBE A SUBIDA: O Neto vai acionar isso lá de baixo
  void _incrementarContador() {
    setState(() {
      // O setState avisa o Flutter: "Mudei o estado! Reconstrua a tela abaixo de mim."
      _contador++;
    });
  }

  @override
  Widget build(BuildContext context) {
    print('🔄 1. [PAI] Reconstruindo tela...');
    return Scaffold(
      // Acessando o dado externo usando "widget."
      appBar: AppBar(title: Text(widget.tituloExterno)),
      body: Center(
        child: Container(
          padding: const EdgeInsets.all(16),
          color: Colors.blue.shade50,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text('NÍVEL 1: Pai (Guarda o Estado)', style: TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 16),
              
              // ⬇️ DESCENDO DADOS E FUNÇÕES PARA O FILHO:
              Nivel2Filho(
                valorAtual: _contador,          // Dado descendo
                aoClicarNoBotao: _incrementarContador, // Função descendo para permitir a subida depois
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// =====================================================================
// NÍVEL 2: O FILHO (O Intermediário / Mensageiro)
// =====================================================================
class Nivel2Filho extends StatelessWidget {
  final int valorAtual;
  final VoidCallback aoClicarNoBotao;

  const Nivel2Filho({
    super.key,
    required this.valorAtual,
    required this.aoClicarNoBotao,
  });

  @override
  Widget build(BuildContext context) {
    print('🔄 2. [FILHO] Repassando dados...');
    return Container(
      padding: const EdgeInsets.all(16),
      color: Colors.green.shade50,
      child: Column(
        children: [
          const Text('NÍVEL 2: Filho (Apenas repassa)', style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 16),
          
          // ⬇️ DESCENDO MAIS UM NÍVEL (PARA O NETO):
          Nivel3Neto(
            numeroParaExibir: valorAtual,      // Dado descendo
            onAumentarPressed: aoClicarNoBotao, // Função descendo
          ),
        ],
      ),
    );
  }
}

// =====================================================================
// NÍVEL 3: O NETO (A Interface Final / O Gatilho)
// =====================================================================
class Nivel3Neto extends StatelessWidget {
  final int numeroParaExibir;
  final VoidCallback onAumentarPressed;

  const Nivel3Neto({
    super.key,
    required this.numeroParaExibir,
    required this.onAumentarPressed,
  });

  @override
  Widget build(BuildContext context) {
    print('🔄 3. [NETO] Desenhando o número $numeroParaExibir...');
    return Container(
      padding: const EdgeInsets.all(16),
      color: Colors.orange.shade50,
      child: Column(
        children: [
          const Text('NÍVEL 3: Neto (Exibe e Interage)', style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Text('Valor: $numeroParaExibir', style: const TextStyle(fontSize: 28)),
          const SizedBox(height: 8),
          ElevatedButton(
            // ⬆️ SUBINDO O EVENTO: Ao clicar, executa a função que veio lá do Pai!
            onPressed: onAumentarPressed, 
            child: const Text('Aumentar (+1)'),
          ),
        ],
      ),
    );
  }
}