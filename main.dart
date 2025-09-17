import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class Aluno {
  String nome;
  String matricula;
  List<double> notas;

  Aluno({required this.nome, required this.matricula, required this.notas});
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Cadastro de Aluno',
      home: CadastroAlunoPage(),
    );
  }
}

class CadastroAlunoPage extends StatefulWidget {
  @override
  _CadastroAlunoPageState createState() => _CadastroAlunoPageState();
}

class _CadastroAlunoPageState extends State<CadastroAlunoPage> {
  final _nomeController = TextEditingController();
  final _matriculaController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Cadastro do Aluno')),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _nomeController,
              decoration: InputDecoration(labelText: 'Nome'),
            ),
            TextField(
              controller: _matriculaController,
              decoration: InputDecoration(labelText: 'Matrícula'),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              child: Text('Próximo'),
              onPressed: () {
                if (_nomeController.text.isNotEmpty &&
                    _matriculaController.text.isNotEmpty) {
                  Aluno aluno = Aluno(
                    nome: _nomeController.text,
                    matricula: _matriculaController.text,
                    notas: [],
                  );
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => CadastroNotasPage(aluno: aluno),
                    ),
                  );
                }
              },
            )
          ],
        ),
      ),
    );
  }
}

class CadastroNotasPage extends StatefulWidget {
  final Aluno aluno;

  CadastroNotasPage({required this.aluno});

  @override
  _CadastroNotasPageState createState() => _CadastroNotasPageState();
}

class _CadastroNotasPageState extends State<CadastroNotasPage> {
  final _notaController = TextEditingController();

  void _adicionarNota() {
    double? nota = double.tryParse(_notaController.text);
    if (nota != null) {
      setState(() {
        widget.aluno.notas.add(nota);
        _notaController.clear();
      });
    }
  }

  void _irParaResumo() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ResumoAlunoPage(aluno: widget.aluno),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Cadastro de Notas')),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _notaController,
              decoration: InputDecoration(labelText: 'Nota'),
              keyboardType: TextInputType.number,
            ),
            SizedBox(height: 10),
            ElevatedButton(
              child: Text('Adicionar Nota'),
              onPressed: _adicionarNota,
            ),
            SizedBox(height: 20),
            ElevatedButton(
              child: Text('Ver Resumo'),
              onPressed: _irParaResumo,
            ),
          ],
        ),
      ),
    );
  }
}

class ResumoAlunoPage extends StatelessWidget {
  final Aluno aluno;

  ResumoAlunoPage({required this.aluno});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Resumo do Aluno')),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Nome: ${aluno.nome}', style: TextStyle(fontSize: 18)),
            Text('Matrícula: ${aluno.matricula}',
                style: TextStyle(fontSize: 18)),
            SizedBox(height: 20),
            Text('Notas:',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            Expanded(
              child: ListView.builder(
                itemCount: aluno.notas.length,
                itemBuilder: (context, index) {
                  return ListTile(
                    title: Text('Nota ${index + 1}: ${aluno.notas[index]}'),
                  );
                },
              ),
            )
          ],
        ),
      ),
    );
  }
}
