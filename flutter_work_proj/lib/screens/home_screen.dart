import 'package:flutter/material.dart';
import '../models/event_model.dart';
import '../widgets/header_user.dart';
import '../widgets/calendar_strip.dart';
import '../widgets/event_card.dart';
import '../widgets/add_event_sheet.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  DateTime _selectedDate = DateTime.now();

  final List<Event> _events = [
    Event(
      id: '1',
      title: 'Зустріч з командою',
      category: 'Робота',
      dateTime: DateTime.now(), // Сьогодні
      color: const Color(0xFFFF8A65),
      location: 'Офіс, 3 поверх',
    ),
    Event(
      id: '2',
      title: 'Обід з Анною',
      category: 'Особисте',
      dateTime: DateTime.now().add(const Duration(days: 1)), // Завтра
      color: const Color(0xFF4DB6AC),
      location: 'Кафе "Львів"',
    ),
    Event(
      id: '3',
      title: 'Тренування',
      category: 'Здоров\'я',
      dateTime: DateTime.now(), // Сьогодні
      color: const Color(0xFF9575CD),
      location: 'Спортзал GymFit',
    ),
  ];

  bool _isSameDay(DateTime date1, DateTime date2) {
    return date1.year == date2.year &&
        date1.month == date2.month &&
        date1.day == date2.day;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const HeaderUser(),
            const SizedBox(height: 20),
            CalendarStrip(
              selectedDate: _selectedDate,
              onDateSelected: (date) {
                setState(() {
                  _selectedDate = date;
                });
              },
            ),
            const SizedBox(height: 20),
            Expanded(
              child: _buildEventListContainer(),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showAddEventModal(context),
        label: const Text('Додати'),
        icon: const Icon(Icons.add),
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Colors.white,
      ),
    );
  }

  Widget _buildEventListContainer() {
    final filteredEvents = _events.where((event) {
      return _isSameDay(event.dateTime, _selectedDate);
    }).toList();

    filteredEvents.sort((a, b) => a.dateTime.compareTo(b.dateTime));

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(30),
          topRight: Radius.circular(30),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 25, bottom: 15),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Розклад',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  '${filteredEvents.length} подій',
                  style: TextStyle(
                    color: Colors.grey[600],
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: filteredEvents.isEmpty
                ? _buildEmptyState()
                : ListView.builder(
                    physics: const BouncingScrollPhysics(),
                    itemCount: filteredEvents.length,
                    itemBuilder: (context, index) {
                      return EventCard(event: filteredEvents[index]);
                    },
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.event_busy, size: 60, color: Colors.grey[300]),
          const SizedBox(height: 10),
          Text(
            'На цей день планів немає',
            style: TextStyle(color: Colors.grey[500]),
          ),
        ],
      ),
    );
  }

  Future<void> _showAddEventModal(BuildContext context) async {
    final result = await showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => const AddEventSheet(),
    );

    if (result != null && result is Event) {
      setState(() {
        _events.add(result);

        _selectedDate = result.dateTime;
      });
    }
  }
}
