mixin ValidationMixins {
  // your methods here
  String? validateEmail(String? value) {
    // return null if valid
    // otherwise string (with the error message) if invalid
    if (value == null || value.isEmpty) {
      return 'Please enter an email address';
    }

    if (value.contains('@') == false) {
      return 'Please enter a valid email';
    }

    return null;
  }

  String? validatePassword(String? value) {
    // return null if valid
    // otherwise string (with the error message) if invalid

    if (value == null || value.isEmpty) {
      return 'Please enter a password';
    }

    if (value.length < 4) {
      return 'Password must be at least 4 characters';
    }

    return null;
  }
}