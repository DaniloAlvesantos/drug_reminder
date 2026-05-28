import 'package:drug_reminder/components/date_picker.dart';
import 'package:drug_reminder/components/modal.dart';
import 'package:flutter/material.dart';

class ReminderComp extends StatefulWidget {
  final Function(int id, DateTime date, String reminder) addHistory;
  const ReminderComp({super.key, required this.addHistory});

  @override
  State<ReminderComp> createState() => _ReminderState();
}

class _ReminderState extends State<ReminderComp> {
  final int id = DateTime.now().millisecondsSinceEpoch;
  DateTime? selectedDate = null;
  String reminder = 'Nenhum lembrete adicionado';

  void setSelectedDate(DateTime date) {
    setState(() {
      selectedDate = date;
    });

    widget.addHistory(id, date, reminder);
  }

  void setReminder(String text) {
    setState(() {
      reminder = text;
    });

    widget.addHistory(id, selectedDate!, reminder);
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Card(
        child: Padding(
          padding: EdgeInsets.all(8.0),
          child: Column(
            spacing: 10,
            mainAxisAlignment: .center,
            children: [
              ListTile(title: Text(reminder)),
              Row(
                children: [
                  DatePickerComp(setSelectedDate: setSelectedDate),
                  ModalComp(setReminder: setReminder),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
