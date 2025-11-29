import 'dart:io';

import 'package:flutter/material.dart';
import '../models/contact.dart';
import '../theme.dart';

class ContactCard extends StatelessWidget {
  final Contact contact;
  final VoidCallback onDelete;
  final int index;

  const ContactCard({
    super.key,
    required this.contact,
    required this.onDelete,
    required this.index,
  });

  String? get _presetCard {
    if (index == 0) return 'assets/Card1.png';
    if (index == 1) return 'assets/Card2.png';
    if (index == 2) return 'assets/Card3.png';
    return null;
  }

  @override
  Widget build(BuildContext context) {
    if (_presetCard != null && contact.imagePath == null) {
      return ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Image.asset(
          _presetCard!,
          fit: BoxFit.cover,
        ),
      );
    }

    return Container(
      decoration: BoxDecoration(
        color: kLightBlue,
        borderRadius: BorderRadius.circular(24),
      ),
      padding: const EdgeInsets.all(12),
      child: Column(
        children: [
          CircleAvatar(
            radius: 32,
            backgroundImage: contact.imagePath != null
                ? FileImage(File(contact.imagePath!))
                : const AssetImage('assets/Avatar.png') as ImageProvider,
          ),
          const SizedBox(height: 8),
          Text(
            contact.name,
            style: const TextStyle(
              color: kGold,
              fontWeight: FontWeight.bold,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 4),
          Text(
            contact.email,
            style: const TextStyle(
              color: Colors.white70,
              fontSize: 12,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 4),
          Text(
            contact.phone,
            style: const TextStyle(
              color: Colors.white70,
              fontSize: 12,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          const Spacer(),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: kRed,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onPressed: onDelete,
              child: const Text(
                'Delete',
                style: TextStyle(color: Colors.white),
              ),
            ),
          ),
        ],
      ),
    );
  }
}