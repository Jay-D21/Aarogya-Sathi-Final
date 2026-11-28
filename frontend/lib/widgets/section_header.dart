// Copyright (c) 2026 Jayesh Patil (Jay-D21). All Rights Reserved.
// Proprietary and Confidential — Unauthorized copying, commercial use, or redistribution is prohibited.

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../config/theme.dart';

/// Google Health-style section header with title and optional trailing action.
/// Usage: SectionHeader(title: 'Key metrics', trailing: 'Customize', onTrailingTap: () {})
/// Consistent section title widget used throughout the app.
/// Renders a bold M3 titleMedium label with an optional action
/// button (e.g. 'See all') aligned to the trailing edge.
class SectionHeader extends StatelessWidget {
  final String title;
  final String? trailing;
  final VoidCallback? onTrailingTap;
  final IconData? icon;

  const SectionHeader({
    super.key,
    required this.title,
    this.trailing,
    this.onTrailingTap,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
      child: Row(
        children: [
          if (icon != null) ...[
            Icon(icon, size: 18, color: AppTheme.primaryTeal),
            const SizedBox(width: 8),
          ],
          Text(
            title,
            style: GoogleFonts.outfit(
              fontSize: 17,
              fontWeight: FontWeight.w700,
              color: AppTheme.textPrimaryOf(context),
              letterSpacing: -0.2,
            ),
          ),
          const Spacer(),
          if (trailing != null)
            GestureDetector(
              onTap: onTrailingTap,
              child: Text(
                trailing!,
                style: GoogleFonts.inter(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: AppTheme.primaryTeal,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
