import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

import 'package:capify/providers/home_provider.dart';
import 'package:capify/screens/explore_screen.dart';
import 'package:capify/services/feed_service.dart';

Future<void> bukaJelajah(WidgetTester tester) async {
  await tester.pumpWidget(
    ChangeNotifierProvider(
      create: (context) => HomeProvider(
        feedService: const FeedService(lamaResponServer: Duration.zero),
      )..muatIsiBeranda(),
      child: const MaterialApp(home: ExploreScreen()),
    ),
  );
  await tester.pump(const Duration(milliseconds: 10));
  await tester.pump();
}
