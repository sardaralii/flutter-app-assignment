import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:url_launcher/url_launcher.dart';
import 'brand_icon_button.dart';

class SocialRow extends StatelessWidget {
  const SocialRow({
    super.key,
    this.linkedin = '',
    this.github = '',
    this.twitter = '',
  });

  final String linkedin;
  final String github;
  final String twitter;

  Future<void> _open(String url) async {
    if (url.isEmpty) return;
    final uri = Uri.parse(url.startsWith('http') ? url : 'https://$url');
    await launchUrl(uri, mode: LaunchMode.externalApplication);
  }

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 14,
      alignment: WrapAlignment.center,
      children: [
        BrandIconButton(
          icon: FontAwesomeIcons.linkedinIn,
          tooltip: 'LinkedIn',
          onTap: () => _open(linkedin),
          bg: const Color(0xFF0A66C2), // LinkedIn brand
          fg: Colors.white,
        ),
        BrandIconButton(
          icon: FontAwesomeIcons.github,
          tooltip: 'GitHub',
          onTap: () => _open(github),
          bg: const Color(0xFF24292E), // GitHub brand
          fg: Colors.white,
        ),
        BrandIconButton(
          icon: FontAwesomeIcons.xTwitter,
          tooltip: 'X (Twitter)',
          onTap: () => _open(twitter),
          bg: Colors.black,
          fg: Colors.white,
        ),
      ],
    );
  }
}
