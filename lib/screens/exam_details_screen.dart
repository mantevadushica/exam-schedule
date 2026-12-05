import 'package:material_ui/material_ui.dart';
import '../models/exam.dart';

class ExamDetailsScreen extends StatelessWidget {
  final Exam exam;

  const ExamDetailsScreen({
    super.key,
    required this.exam,
  });

  @override
  Widget build(BuildContext context) {
    final DateTime now = DateTime.now();
    final bool isPast = exam.dateTime.isBefore(now);
    final Duration remaining = exam.dateTime.difference(now);

    final String date =
        '${exam.dateTime.day}.${exam.dateTime.month}.${exam.dateTime.year}';

    final String time =
        '${exam.dateTime.hour.toString().padLeft(2, '0')}:${exam.dateTime.minute.toString().padLeft(2, '0')}';

    return Scaffold(
      appBar: AppBar(
        title: const Text('Детали за испит'),
        backgroundColor: Colors.blue.shade100,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Icon(
              Icons.school,
              size: 80,
              color: Colors.blue.shade700,
            ),
            const SizedBox(height: 20),
            Text(
              exam.subjectName,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 25),
            Card(
              child: Column(
                children: [
                  ListTile(
                    leading: const Icon(Icons.calendar_today),
                    title: const Text('Датум на испит'),
                    subtitle: Text(date),
                  ),
                  const Divider(),
                  ListTile(
                    leading: const Icon(Icons.access_time),
                    title: const Text('Време'),
                    subtitle: Text(time),
                  ),
                  const Divider(),
                  ListTile(
                    leading: const Icon(Icons.location_on),
                    title: const Text('Простории'),
                    subtitle: Text(exam.rooms.join(', ')),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 25),
            Card(
              color: isPast
                  ? Colors.grey.shade200
                  : Colors.blue.shade50,
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    Icon(
                      isPast ? Icons.check_circle : Icons.timer,
                      size: 40,
                      color: isPast ? Colors.grey : Colors.blue,
                    ),
                    const SizedBox(height: 12),
                    Text(
                      isPast
                          ? 'Испитот е поминат'
                          : 'Преостанато време до испитот',
                      textAlign: TextAlign.center,
                      style: const TextStyle(fontSize: 16),
                    ),
                    const SizedBox(height: 10),
                    if (!isPast)
                      Text(
                        '${remaining.inDays} дена, ${remaining.inHours % 24} часа',
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}