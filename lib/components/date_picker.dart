import 'package:flutter/material.dart';

class DatePickerComp extends StatefulWidget {
  final Function(DateTime) setSelectedDate;

  const DatePickerComp({super.key, required this.setSelectedDate});

  @override
  State<DatePickerComp> createState() => _DatePickerState();
}

class _DatePickerState extends State<DatePickerComp> {
  DateTime? selectedDate = null;

  @override
  Widget build(BuildContext context) {
    Future<void> selectDate() async {
      DateTime todayDate = DateTime.now();
      TimeOfDay todayTime = TimeOfDay.now();

      final DateTime? pickedDate = await showDatePicker(
        context: context,
        initialDate: DateTime.now(),
        firstDate: DateTime(todayDate.year),
        lastDate: DateTime(todayDate.year + 10),
      );

      if(pickedDate == null) {
        return;
      }

      final TimeOfDay? pickedTime = await showTimePicker(
        initialTime: TimeOfDay(hour: todayTime.hour, minute: todayTime.minute),
        context: context.mounted ? context : context,
        builder: (BuildContext context, Widget? child) {
          return MediaQuery(
            data: MediaQuery.of(context).copyWith(alwaysUse24HourFormat: true),
            child: child!,
          );
        },
      );

      if (pickedDate == null || pickedTime == null) {
        return;
      }

      final DateTime selectedDateTime = DateTime.utc(
        pickedDate.year,
        pickedDate.month,
        pickedDate.day,
        pickedTime.hour,
        pickedTime.minute,
      );

      setState(() {
        selectedDate = selectedDateTime;
      });

      widget.setSelectedDate(selectedDateTime);
    }

    return Column(
      mainAxisSize: .min,
      spacing: 20.0,
      children: <Widget>[
        Container(
          margin: EdgeInsets.only(left: 16.0),
          child: Text(
            selectedDate != null
                ? selectedDate.toString()
                : 'Nenhuma data selecionada',
            style: TextStyle(fontWeight: .bold),
          ),
        ),
        OutlinedButton(
          onPressed: selectDate,
          child: const Text('Selecionar Data'),
        ),
      ],
    );
  }
}
