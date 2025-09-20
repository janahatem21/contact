import 'dart:io';
import 'package:contact/models/contact.dart';
import 'package:contact/widgets/image_picker_service.dart';
import 'package:contact/widgets/validators.dart';
import 'package:lottie/lottie.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'custom_text_form_field.dart';

class AddContactSheet extends StatefulWidget {
  const AddContactSheet({required this.contacts,super.key, required this.updateUi});
final VoidCallback updateUi;
final List <Contact> contacts;

  @override
  State<AddContactSheet> createState() => _AddContactSheetState();
}

class _AddContactSheetState extends State<AddContactSheet> {
  File? pickedImage;
  final ImagePickerService _imagePickerService = ImagePickerService();

  final TextEditingController userNameCtrl = TextEditingController();
  final TextEditingController userEmailCtrl = TextEditingController();
  final TextEditingController userPhoneCtrl = TextEditingController();

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.sizeOf(context).height;
    double width = MediaQuery.sizeOf(context).width;

    return SingleChildScrollView(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom + 20,
      ),
      child: Container(
        decoration: const BoxDecoration(
          color: Color(0xFF29384D),
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(23),
            topRight: Radius.circular(23),
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                Expanded(
                  flex: 2,
                  child: InkWell(
                    onTap: () async {
                      final image =
                      await _imagePickerService.pickImageFromGallery();
                      if (image != null) {
                        pickedImage = image;
                        setState(() {});
                      }
                    },
                    child: Container(
                      height: height * 0.16,
                      width: width * 0.16,
                      decoration: BoxDecoration(
                        border: Border.all(color: const Color(0xFFFFF1D4)),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: pickedImage == null
                          ? Lottie.asset("assets/animations/image_picker.json")
                          : ClipRRect(
                        borderRadius: BorderRadius.circular(16),
                        child: Image.file(
                          pickedImage!,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  flex: 3,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        userNameCtrl.text.isEmpty
                            ? "User Name"
                            : userNameCtrl.text,
                        style: const TextStyle(
                          color: Color(0xFFFFF1D4),
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const Divider(color: Color(0xFFFFF1D4)),
                      Text(
                        userEmailCtrl.text.isEmpty
                            ? "example@email.com"
                            : userEmailCtrl.text,
                        style: const TextStyle(
                          color: Color(0xFFFFF1D4),
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const Divider(color: Color(0xFFFFF1D4)),
                      Text(
                        userPhoneCtrl.text.isEmpty
                            ? "+200000000000"
                            : userPhoneCtrl.text,
                        style: const TextStyle(
                          color: Color(0xFFFFF1D4),
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const Divider(color: Color(0xFFFFF1D4)),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Form(
              key: formKey,
              child: Column(
                children: [
                  CustomTextFormField(
                    controller: userNameCtrl,
                    hintText: "Enter User Name",
                    validator: Validators.nonEmptyField,
                    onChanged: (_) => setState(() {}),
                  ),
                  SizedBox(height: height * 0.02),
                  CustomTextFormField(
                    controller: userEmailCtrl,
                    hintText: "Enter User Email",
                    validator: Validators.emailValidation,
                    onChanged: (_) => setState(() {}),
                  ),
                  SizedBox(height: height * 0.02),
                  CustomTextFormField(
                    controller: userPhoneCtrl,
                    hintText: "Enter User Phone",
                    validator: Validators.nonEmptyField,
                    onChanged: (_) => setState(() {}),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                if (formKey.currentState!.validate()) {
                  Contact contact = Contact(name: userNameCtrl.text, email: userEmailCtrl.text, phone: userPhoneCtrl.text, image: pickedImage);
                  Navigator.of(context).pop();
                  widget.contacts.add(contact);
                  widget.updateUi();
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFFFF1D4),
                fixedSize: Size(width, height * .06),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              child: const Text(
                "Enter User",
                style: TextStyle(
                  color: Color(0xFF29384D),
                  fontSize: 16,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ),
            SizedBox(height: height * .01)
          ],
        ),
      ),
    );
  }
}
