import 'package:hooks_riverpod/hooks_riverpod.dart';

/// A simple provider that exposes the string shown in the app.
final helloProvider = Provider<String>((ref) => 'Hello Riverpod');
