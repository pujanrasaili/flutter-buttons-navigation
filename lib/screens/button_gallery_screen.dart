import 'package:flutter/material.dart';

import '../widgets/section_title.dart';
import 'login_screen.dart';
import 'profile_screen.dart';
import 'settings_screen.dart';

class ButtonGallery extends StatefulWidget {
  const ButtonGallery({super.key});

  @override
  State<ButtonGallery> createState() => _ButtonGalleryState();
}

class _ButtonGalleryState extends State<ButtonGallery> {
  String selectedPeriod = 'day';
  bool isFavourite = false;

  void showMessage(String text) {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(text), behavior: SnackBarBehavior.floating),
    );
  }

  // open the add screen and show what it sends back
  Future<void> openAdd() async {
    final result = await Navigator.pushNamed(context, '/add');
    if (!mounted) return;
    if (result != null) {
      showMessage('Added: $result');
    }
  }

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Button Gallery'),
        centerTitle: true,
        automaticallyImplyLeading: false,
        actions: [
          IconButton(
            tooltip: 'Settings',
            icon: const Icon(Icons.settings),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const SettingsScreen(),
                ),
              );
            },
          ),
        ],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 90),
          children: [
            // top banner
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: color.primaryContainer,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                children: [
                  Icon(Icons.widgets, size: 36, color: color.primary),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: Text(
                      'Try each button to see how Flutter navigation works.',
                    ),
                  ),
                ],
              ),
            ),

            // segmented
            const SectionTitle(title: 'Segmented Button', icon: Icons.view_week),
            SizedBox(
              width: double.infinity,
              child: SegmentedButton<String>(
                segments: const [
                  ButtonSegment(
                    value: 'day',
                    label: Text('Day'),
                    icon: Icon(Icons.today),
                  ),
                  ButtonSegment(
                    value: 'week',
                    label: Text('Week'),
                    icon: Icon(Icons.view_week),
                  ),
                  ButtonSegment(
                    value: 'month',
                    label: Text('Month'),
                    icon: Icon(Icons.calendar_month),
                  ),
                ],
                selected: {selectedPeriod},
                onSelectionChanged: (value) {
                  setState(() {
                    selectedPeriod = value.first;
                  });
                },
              ),
            ),

            // basic buttons
            const SectionTitle(title: 'Basic Buttons', icon: Icons.smart_button),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: [
                ElevatedButton(
                  onPressed: () => Navigator.pushNamed(context, '/details'),
                  child: const Text('Elevated'),
                ),
                FilledButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const ProfileScreen(),
                      ),
                    );
                  },
                  child: const Text('Filled'),
                ),
                FilledButton.tonal(
                  onPressed: () => Navigator.pushNamed(context, '/settings'),
                  child: const Text('Tonal'),
                ),
                OutlinedButton(
                  onPressed: openAdd,
                  child: const Text('Outlined'),
                ),
                TextButton(
                  onPressed: () => showMessage('Text button pressed'),
                  child: const Text('Text'),
                ),
              ],
            ),

            // buttons with icon
            const SectionTitle(title: 'Buttons with Icon', icon: Icons.touch_app),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: [
                FilledButton.icon(
                  onPressed: openAdd,
                  icon: const Icon(Icons.add),
                  label: const Text('Add'),
                ),
                FilledButton.tonalIcon(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const ProfileScreen(),
                      ),
                    );
                  },
                  icon: const Icon(Icons.person),
                  label: const Text('Profile'),
                ),
                OutlinedButton.icon(
                  onPressed: () => Navigator.pushNamed(context, '/details'),
                  icon: const Icon(Icons.info_outline),
                  label: const Text('Details'),
                ),
                TextButton.icon(
                  onPressed: () {
                    setState(() {
                      isFavourite = !isFavourite;
                    });
                    showMessage(
                      isFavourite ? 'Added to favourites' : 'Removed from favourites',
                    );
                  },
                  icon: Icon(
                    isFavourite ? Icons.favorite : Icons.favorite_border,
                  ),
                  label: const Text('Favourite'),
                ),
              ],
            ),

            // icon buttons
            const SectionTitle(title: 'Icon Buttons', icon: Icons.circle_outlined),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                IconButton(
                  tooltip: 'Home',
                  icon: const Icon(Icons.home),
                  onPressed: () => showMessage('Home'),
                ),
                IconButton.filled(
                  tooltip: 'Like',
                  icon: const Icon(Icons.thumb_up),
                  onPressed: () => showMessage('Liked'),
                ),
                IconButton.filledTonal(
                  tooltip: 'Cloud',
                  icon: const Icon(Icons.cloud_outlined),
                  onPressed: () => showMessage('Cloud sync started'),
                ),
                IconButton.outlined(
                  tooltip: 'Settings',
                  icon: const Icon(Icons.settings),
                  onPressed: () => Navigator.pushNamed(context, '/settings'),
                ),
              ],
            ),

            // custom buttons
            const SectionTitle(title: 'Custom Buttons', icon: Icons.brush),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.teal,
                      foregroundColor: Colors.white,
                      shape: const StadiumBorder(),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                    onPressed: () => showMessage('Approved'),
                    icon: const Icon(Icons.check_circle),
                    label: const Text('Approve'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red.shade600,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                    onPressed: () {
                      // logout replaces the gallery with login
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const LoginScreen(),
                        ),
                      );
                    },
                    icon: const Icon(Icons.logout),
                    label: const Text('Logout'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: openAdd,
        icon: const Icon(Icons.add),
        label: const Text('New'),
      ),
    );
  }
}
