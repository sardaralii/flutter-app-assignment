import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../data/profile.dart';
import '../widgets/contact_card.dart';
import '../widgets/social_row.dart';
import 'about_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final cs = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('My Profile')),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const AboutScreen())),
        backgroundColor: cs.primary,
        child: const Icon(Icons.info_outline),
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(vertical: 24),
        children: [
          // Avatar
          Center(
            child: CircleAvatar(
              radius: 58,
              backgroundImage: const AssetImage('assets/profile.jpg'),
              onBackgroundImageError: (_, __) {},
            ),
          ),
          const SizedBox(height: 16),

          // Name & Profession
          Center(
            child: Text(
              ProfileData.name,
              style: GoogleFonts.roboto(textStyle: textTheme.headlineSmall, fontWeight: FontWeight.w700),
            ),
          ),
          const SizedBox(height: 6),
          Center(
            child: Text(
              ProfileData.profession,
              style: textTheme.titleMedium?.copyWith(color: Colors.blueGrey[600]),
              textAlign: TextAlign.center,
            ),
          ),

          const SizedBox(height: 16),

          // Bio
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18),
            child: Text(ProfileData.bio, style: textTheme.bodyMedium, textAlign: TextAlign.center),
          ),

          const SizedBox(height: 16),
          const Divider(indent: 16, endIndent: 16),

          // Contact Card
          ContactCard(email: ProfileData.email, phone: ProfileData.phone, location: ProfileData.location),

          // Social buttons card
          Card(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 12),
              child: SocialRow(
                linkedin: ProfileData.linkedin,
                github: ProfileData.github,
                twitter: ProfileData.twitter,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
