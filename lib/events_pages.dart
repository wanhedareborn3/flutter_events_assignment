import 'dart:ui';
import 'package:flutter/material.dart';
import 'navbar.dart';
import 'add_event.dart';


class MyEventsScreen extends StatefulWidget {
  const MyEventsScreen({super.key});

  @override
  State<MyEventsScreen> createState() => _MyEventsScreenState();
}

class _MyEventsScreenState extends State<MyEventsScreen> {
  // static list of events
  final List<Map<String, String>> _eventList = [
    {
      'title': 'Test Event',
      'date': '2026-02-13 - 2026-02-14',
      'image': 'assets/images/event1.jpg',
      'location': 'Default Location',
    },
    {
      'title': 'Flutter Conference',
      'date': '2026-08-31 - 2026-08-31',
      'image': 'assets/images/event2.png',
      'location': 'Default Location',
    },
    {
      'title': 'Hackathon 2026',
      'date': '2026-09-15 - 2026-09-15',
      'image': 'assets/images/event3.jpg',
      'location': 'Default Location',
    },
    {
      'title': 'Tech Meetup',
      'date': '2026-10-05 - 2026-10-05',
      'image': 'assets/images/event4.jpg',
      'location': 'Default Location',
    },
    {
      'title': 'DJ Night',
      'date': '2026-11-20 - 2026-11-22',
      'image': 'assets/images/event5.jpeg',
      'location': 'Default Location',
    },
  ];

  // which events are favorited
  final Set<int> _favIndexes = {};

  // adding event flow (push to add_event.dart)
  Future<void> _handleAddEvent() async {
    final newEvent = await Navigator.push<Map<String, String>>(
      context,
      MaterialPageRoute(builder: (context) => const AddEventPage()),
    );
    if (newEvent != null) {
      setState(() {
        _eventList.add(newEvent);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF382B59),
              Color(0xFF2B2040),
              Color(0xFF03000C),
            ],
            stops: [0.0, 0.7, 1.0],
          ),
        ),
        child: CustomScrollView(
          slivers: [
            SliverAppBar(
              backgroundColor: Colors.transparent,
              elevation: 0,
              pinned: true,
              expandedHeight: 80,
              flexibleSpace: const FlexibleSpaceBar(
                titlePadding: EdgeInsets.only(left: 24, bottom: 16),
                title: Text(
                  "Events", // keeping simple title
                  style: TextStyle(
                    fontSize: 36,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1,
                    color: Colors.white,
                  ),
                ),
                centerTitle: false,
              ),
            ),
            SliverList(
              delegate: SliverChildBuilderDelegate(
                    (context, index) {
                  final currentEvent = _eventList[index];
                  return _buildEventCard(currentEvent, index);
                },
                childCount: _eventList.length,
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: CustomBottomNavBar(
        currentIndex: 1,
        onTap: (index) {
          // TODO: wire this properly when nav is ready
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _handleAddEvent,
        backgroundColor: const Color(0xFF8B00FF),
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }

  // card widget for each event
  Widget _buildEventCard(Map<String, String> listtt, int idx) {
    final alreadyFav = _favIndexes.contains(idx);

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.07),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Colors.white.withOpacity(0.18), width: 1.2),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.3),
                  blurRadius: 16,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // event image + fav button
                ClipRRect(
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
                  child: Stack(
                    children: [
                      Image.asset(
                        listtt['image'] ?? 'assets/images/event1.jpg',
                        height: 140,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                      Positioned(
                        top: 8,
                        right: 8,
                        child: Container(
                          padding: const EdgeInsets.all(1),
                          decoration: BoxDecoration(
                            color: Colors.black.withOpacity(0.4),
                            shape: BoxShape.circle,
                          ),
                          child: IconButton(
                            icon: Icon(
                              alreadyFav ? Icons.favorite : Icons.favorite_border,
                              color: alreadyFav ? Colors.red : Colors.white,
                              size: 25,
                            ),
                            onPressed: () {
                              setState(() {
                                if (alreadyFav) {
                                  _favIndexes.remove(idx);
                                } else {
                                  _favIndexes.add(idx);
                                }
                              });
                            },
                            splashRadius: 5,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                // text details
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        listtt['title'] ?? '',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        listtt['location'] ?? '',
                        style: TextStyle(
                          color: Colors.white.withOpacity(0.7),
                          fontSize: 12,
                          letterSpacing: 0.5,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        listtt['date'] ?? '',
                        style: TextStyle(
                          color: Colors.white.withOpacity(0.7),
                          fontSize: 12,
                          letterSpacing: 0.5,
                        ),
                      ),
                      const SizedBox(height: 12),

                      // buttons row
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          OutlinedButton(
                            onPressed: () {
                              // quick popup with details
                              showDialog(
                                context: context,
                                builder: (context) {
                                  return AlertDialog(
                                    backgroundColor: const Color(0xFF2B2040),
                                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                                    title: Text(
                                      listtt['title'] ?? '',
                                      style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                                    ),
                                    content: SizedBox(
                                      width: 300,
                                      child: SingleChildScrollView(
                                        child: Column(
                                          mainAxisSize: MainAxisSize.min,
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            if (listtt['image'] != null)
                                              ClipRRect(
                                                borderRadius: BorderRadius.circular(8),
                                                child: Image.asset(
                                                  listtt['image']!,
                                                  height: 100,
                                                  width: double.infinity,
                                                  fit: BoxFit.cover,
                                                ),
                                              ),
                                            const SizedBox(height: 12),
                                            Text('Location: ${listtt['location'] ?? ''}', style: const TextStyle(color: Colors.white70)),
                                            const SizedBox(height: 8),
                                            Text('Date: ${listtt['date'] ?? ''}', style: const TextStyle(color: Colors.white70)),
                                          ],
                                        ),
                                      ),
                                    ),
                                    actions: [
                                      TextButton(
                                        onPressed: () => Navigator.pop(context),
                                        child: const Text('Close', style: TextStyle(color: Colors.deepPurple)),
                                      ),
                                    ],
                                  );
                                },
                              );
                            },
                            style: OutlinedButton.styleFrom(
                              side: BorderSide(color: Colors.white.withOpacity(0.7)),
                              foregroundColor: Colors.white,
                              backgroundColor: Colors.white.withOpacity(0.05),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(30),
                              ),
                            ),
                            child: const Text("Details"),
                          ),
                          const SizedBox(width: 8),
                          OutlinedButton(
                            onPressed: () { },
                            style: OutlinedButton.styleFrom(
                              side: BorderSide(color: Colors.white.withOpacity(0.7)),
                              foregroundColor: Colors.white,
                              backgroundColor: Colors.white.withOpacity(0.05),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(30),
                              ),
                            ),
                            child: const Text("Reserve"),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
