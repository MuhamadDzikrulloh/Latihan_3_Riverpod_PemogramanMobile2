import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../riverpod/hello_riverpod.dart';
import '../widgets/hello_label.dart';

class HomeScreen extends HookConsumerWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final counter = useState(0);
    final hello = ref.watch(helloProvider);

    return Scaffold(
      // No AppBar to match the provided screenshot; keep content under the
      // status bar/notch using SafeArea.
      body: SafeArea(
        child: GestureDetector(
          // Allow tapping anywhere to increment the counter (no FAB visible
          // in the screenshot but we keep increment behaviour).
          onTap: () => counter.value++,
          child: Container(
            width: double.infinity,
            height: double.infinity,
            color: Colors.white,
            child: Center(
              child: HelloLabel(
                text: '$hello ${counter.value}',
                fontSize: 14,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
