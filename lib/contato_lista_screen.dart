import 'package:flutter/material.dart';
import 'package:flutter_lista/contato.dart';

class ContatoListaScreen extends StatefulWidget {
  const ContatoListaScreen({super.key});

  @override
  State<ContatoListaScreen> createState() => ContatoListaScreenState();
}

class ContatoListaScreenState extends State<ContatoListaScreen> {
  List<Contato> contatos = [
    Contato(id: 1, nome: "Miguel", sobrenome: "Lima"),
    Contato(id: 2, nome: "Guilherme", sobrenome: "Almeida"),
    Contato(id: 3, nome: "Fernando", sobrenome: "Sobrenome"),
    Contato(id: 4, nome: "Gabriel", sobrenome: "Nogueira"),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 125, 172, 253),
        title: Center(child: Text("Contato: Lista")),
      ),

      body: Column(
        children: contatos.map((contato) {
          return Container(
            width: double.infinity,
            height: 40,
            decoration: BoxDecoration(
              color: const Color.fromARGB(255, 255, 238, 177),
              border: BoxBorder.all(color: Colors.black, width: 1),
            ),

            child: Row(
              children: [
                Expanded(flex: 1, child: Text(contato.id.toString())),
                Expanded(
                  flex: 5,
                  child: Text('${contato.nome} ${contato.sobrenome}'),
                ),
                Expanded(
                  flex: 1,
                  child: IconButton(onPressed: () {}, icon: Icon(Icons.delete)),
                ),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }
}
