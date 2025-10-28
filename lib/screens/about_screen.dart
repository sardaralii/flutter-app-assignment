import 'package:flutter/material.dart';
import '../data/profile.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  Widget _sectionTitle(BuildContext context, String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        title,
        style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('About Me'),
        leading: IconButton(icon: const Icon(Icons.arrow_back), onPressed: () => Navigator.of(context).pop()),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _sectionTitle(context, 'Education'),
          ...ProfileData.education.map(
            (e) => ListTile(leading: const Icon(Icons.school_outlined), title: Text(e)),
          ),

          const SizedBox(height: 16),
          _sectionTitle(context, 'Skills'),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: ProfileData.skills
                .map((s) => Chip(
                      label: Text(s),
                      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    ))
                .toList(),
          ),

          const SizedBox(height: 16),
          _sectionTitle(context, 'Hobbies'),
          ...ProfileData.hobbies.map(
            (h) => ListTile(leading: const Icon(Icons.favorite_outline), title: Text(h, style: t.bodyMedium)),
          ),
        ],
      ),
    );
  }
}
