import 'package:flutter/material.dart';

class ContactCard extends StatelessWidget {
  const ContactCard({
    super.key,
    required this.email,
    required this.phone,
    required this.location,
  });

  final String email;
  final String phone;
  final String location;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    Widget row(IconData icon, String text) => Row(
          children: [
            Icon(icon, color: cs.primary),
            const SizedBox(width: 12),
            Expanded(child: Text(text, style: textTheme.bodyMedium)),
          ],
        );

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            row(Icons.email_outlined, email),
            const SizedBox(height: 12),
            row(Icons.phone_outlined, phone),
            const SizedBox(height: 12),
            row(Icons.location_on_outlined, location),
          ],
        ),
      ),
    );
  }
}
