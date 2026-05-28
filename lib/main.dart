import 'package:drug_reminder/components/reminder.dart';
import 'package:drug_reminder/dtos/history.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const DrugReminder());
}

class DrugReminder extends StatelessWidget {
  const DrugReminder({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Drug Reminder',
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.red)),
      home: const HomeScreen(title: 'Drug Reminder'),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key, required this.title});

  final String title;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<ReminderComp> reminders = [];
  List<History> history = [];

  void addHistory(int id, DateTime date, String reminder) {
    setState(() {
      history.add(History(id: id, pickedDate: date, reminder: reminder));
    });
  }

  @override
  void initState() {
    super.initState();
    reminders.add(ReminderComp(addHistory: addHistory));
  }

  void addDatePicker() {
    setState(() {
      reminders.add(ReminderComp(addHistory: addHistory));
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Center(
        child: ListView(
          padding: EdgeInsets.all(8.0),
          children: [
            Column(mainAxisAlignment: .center, children: [...reminders])
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: addDatePicker,
        child: const Icon(Icons.add),
      ),
    );
  }
}
