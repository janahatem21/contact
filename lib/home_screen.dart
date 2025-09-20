import 'package:contact/widgets/add_contact_sheet.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'models/contact.dart';
import 'widgets/contact_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Contact> contacts = [];

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: const Color(0xFF29384D),
      appBar: AppBar(
        backgroundColor: const Color(0xFF29384D),
        title: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            SizedBox(
              width: size.width * 0.5,
              child: Image.asset(
                "assets/images/logo.png",
                fit: BoxFit.contain,
              ),
            ),
          ],
        ),
      ),
      body: contacts.isEmpty
          ? Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Lottie.asset(
              "assets/animations/empty.json",
              width: 200,
              height: 200,
              fit: BoxFit.fill,
            ),
            const SizedBox(height: 10),
            const Text(
              "There is No Contacts added here!",
              style: TextStyle(
                color: Color(0xFFFFF1D4),
                fontSize: 20,
                fontWeight: FontWeight.w400,
              ),
            ),
          ],
        ),
      )
          : GridView.builder(
        padding: const EdgeInsets.all(12),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 0.7,
        ),
        itemCount: contacts.length,
        itemBuilder: (context, index) {
          return ContactCard(
            contact: contacts[index],
            onDelete: () => deleteContact(index),
          );
        },
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endDocked,
      floatingActionButton: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          if (contacts.isNotEmpty)
            FloatingActionButton(
              backgroundColor: Colors.red,
              onPressed: () {
                if (contacts.isNotEmpty) {
                  deleteContact(contacts.length - 1);
                }
              },
              child: const Icon(Icons.delete, color: Colors.white),
            ),
          if (contacts.length < 6) const SizedBox(height: 10),
          FloatingActionButton(
            backgroundColor: const Color(0xFFFFF1D4),
            onPressed: showBottomSheetModal,
            child: const Icon(Icons.add, color: Color(0xFF29384D)),
          ),
        ],
      ),
    );
  }

  void deleteContact(int index) {
    contacts.removeAt(index);
    setState(() {});
  }

  void showBottomSheetModal() {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF29384D),
      isScrollControlled: true,
      builder: (context) => AddContactSheet(
        contacts: contacts,
        updateUi: () {
          setState(() {});
        },
      ),
    );
  }
}
