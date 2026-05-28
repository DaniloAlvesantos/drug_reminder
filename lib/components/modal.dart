import 'package:flutter/material.dart';

class ModalComp extends StatefulWidget {
  final Function(String) setReminder;
  const ModalComp({super.key, required this.setReminder});

  @override
  State<ModalComp> createState() => _ModalCompState();
}

class _ModalCompState extends State<ModalComp> {
  final TextEditingController _controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        margin: const EdgeInsets.only(top: 40.0),
        child: ElevatedButton(
        child: const Text('Adicionar Lembrete'),
        onPressed: () {
          showModalBottomSheet<void>(
            context: context,
            builder: (BuildContext context) {
              return Container(
                height: 200,
                padding: EdgeInsets.all(20.0),
                color: Colors.white10,
                child: Center(
                  child: Column(
                    spacing: 10,
                    mainAxisAlignment: .center,
                    mainAxisSize: .min,
                    children: <Widget>[
                      const Text('Adicione um lembrete:'),
                      TextField(
                        controller: _controller,
                        onChanged: (value) {
                          widget.setReminder(_controller.text);
                        },
                        decoration: InputDecoration(
                          border: OutlineInputBorder(),
                          labelText: 'Lembrete',
                        ),
                      ),
                      OutlinedButton(
                        child: const Text('Fechar'),
                        onPressed: () => Navigator.pop(context),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
      )
    );
  }
}
