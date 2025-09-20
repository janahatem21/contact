class Validators {
  static String? nonEmptyField(String? value) {
    if (value == null) {
      return "You must enter a value";
    }
    return null;
  }

  static String? emailCombinationValidator(String? value) {
    String? result = nonEmptyField(value);
    if (result == null) {
      return emailValidation(value);
    }
    return result;
  }

  static String? emailValidation(String? value) {
    if (value == null || value
        .trim()
        .isEmpty) {
      return "Email cannot be empty";
    }

    final RegExp emailRegex = RegExp(
      r"^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$",
    );

    if (emailRegex.hasMatch(value)) {
      return null;
    } else {
      return "Enter a valid email address";
    }
  }
}