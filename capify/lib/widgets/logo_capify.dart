import 'package:flutter/material.dart';

import '../utils/warna_capify.dart';

class LogoCapify extends StatelessWidget {
  static const double batasLayarLebar = 600;

  final double ukuranMobile;
  final double ukuranDesktop;

  const LogoCapify({
    super.key,
    required this.ukuranMobile,
    required this.ukuranDesktop,
  });

  @override
  Widget build(BuildContext context) {
    bool isLayarLebar = MediaQuery.sizeOf(context).width >= batasLayarLebar;
    double ukuran = isLayarLebar ? ukuranDesktop : ukuranMobile;
    int lebarGambar = (ukuran * MediaQuery.devicePixelRatioOf(context)).ceil();

    return Container(
      width: ukuran,
      height: ukuran,
      padding: EdgeInsets.all(ukuran * 0.12),
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: WarnaCapify.krem,
        shape: BoxShape.circle,
        border: Border.all(color: WarnaCapify.coklatTua, width: ukuran / 30),
      ),
      child: Image.asset(
        'assets/images/logo_capify.png',
        cacheWidth: lebarGambar,
        semanticLabel: 'Logo Capify',
      ),
    );
  }
}
