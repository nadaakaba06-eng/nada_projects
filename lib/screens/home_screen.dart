import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import '../models/contact.dart';
import '../theme.dart';
import '../widgets/add_contact_bottom_sheet.dart';
import '../widgets/contact_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<Contact> _contacts = [];

  bool get _isFull => _contacts.length >= 6;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kDarkBlue,
      appBar: AppBar(
        backgroundColor: kDarkBlue,
        elevation: 0,
        centerTitle: true,
        title: Image.asset(
          'assets/RouteLogo.png',
          width: 100,
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: _contacts.isEmpty ? _buildEmptyState() : _buildContactsGrid(),
      ),
      floatingActionButton: _isFull
          ? null
          : FloatingActionButton(
        backgroundColor: kGold,
        foregroundColor: kDarkBlue,
        onPressed: () async {
          final newContact = await showModalBottomSheet<Contact>(
            context: context,
            isScrollControlled: true,
            backgroundColor: Colors.transparent,
            builder: (ctx) {
              return const AddContactBottomSheet();
            },
          );
          if (newContact != null) {
            setState(() {
              _contacts.add(newContact);
            });
          }
        },
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Expanded(
          child: Center(
            child: Lottie.asset(
              'assets/empty_list.json',
              repeat: true,
            ),
          ),
        ),
        const SizedBox(height: 8),
        const Text(
          'There Is No Contacts Added Here',
          style: TextStyle(
            color: kGold,
            fontSize: 16,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  Widget _buildContactsGrid() {
    return GridView.builder(
      itemCount: _contacts.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 16,
        crossAxisSpacing: 16,
        childAspectRatio: 0.7,
      ),
      itemBuilder: (context, index) {
        final contact = _contacts[index];
        return ContactCard(
          contact: contact,
          index: index,
          onDelete: () {
            setState(() {
              _contacts.removeAt(index);
            });
          },
        );
      },
    );
  }
}