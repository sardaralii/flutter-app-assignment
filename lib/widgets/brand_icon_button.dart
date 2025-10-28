import 'package:flutter/material.dart';

class BrandIconButton extends StatelessWidget {
  const BrandIconButton({
    super.key,
    required this.icon,
    required this.onTap,
    required this.tooltip,
    required this.bg,
    required this.fg,
  });

  final IconData icon;
  final VoidCallback onTap;
  final String tooltip;
  final Color bg;
  final Color fg;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: tooltip,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(22),
        child: Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            color: bg,
            borderRadius: BorderRadius.circular(22),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.06),
                blurRadius: 8,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: Icon(icon, color: fg, size: 22),
        ),
      ),
    );
  }
}
