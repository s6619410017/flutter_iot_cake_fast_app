import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import '../models/cake_shop.dart';

class CakeShopDetailUi extends StatelessWidget {
  final CakeShop cakeShop;

  const CakeShopDetailUi({super.key, required this.cakeShop});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: Text(cakeShop.name ?? ''),
        backgroundColor: Colors.red,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            /// 🔥 รูปภาพ (ปรับสัดส่วนแล้ว)
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                children: [
                  /// แถวบน
                  Center(
                    child: FractionallySizedBox(
                      widthFactor: 1,
                      child: AspectRatio(
                        aspectRatio: 2.4,
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: Image.asset(
                            'assets/images/${cakeShop.image1}',
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    ),
                  ),

                  SizedBox(height: 10),

                  /// แถวล่าง
                  Row(
                    children: [
                      Expanded(
                        child: AspectRatio(
                          aspectRatio: 1.2,
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: Image.asset(
                              'assets/images/${cakeShop.image2}',
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(width: 10),
                      Expanded(
                        child: AspectRatio(
                          aspectRatio: 1.2,
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: Image.asset(
                              'assets/images/${cakeShop.image3}',
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            /// 🔥 Card ข้อมูลร้าน
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Card(
                elevation: 5,
                shadowColor: Colors.black26,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  child: Column(
                    children: [
                      ListTile(
                        leading: Icon(Icons.store, color: Colors.black54),
                        title: Text(cakeShop.name ?? ''),
                      ),
                      ListTile(
                        leading: Icon(Icons.location_on, color: Colors.black54),
                        title: Text(cakeShop.address ?? ''),
                      ),
                      ListTile(
                        leading: Icon(Icons.phone, color: Colors.green),
                        title: Text(cakeShop.phone ?? ''),
                      ),
                      ListTile(
                        leading: Icon(Icons.language, color: Colors.orange),
                        title: Text(cakeShop.website ?? ''),
                      ),
                      ListTile(
                        leading: Icon(Icons.facebook, color: Colors.blue),
                        title: Text(cakeShop.facebook ?? ''),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            SizedBox(height: 10),

            /// 🔥 MAP จริง (สวยขึ้น)
            Padding(
              padding: const EdgeInsets.all(12),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: SizedBox(
                  height: 220,
                  child: FlutterMap(
                    options: MapOptions(
                      initialCenter: LatLng(
                        cakeShop.lat ?? 13.736717,
                        cakeShop.lng ?? 100.523186,
                      ),
                      initialZoom: 15,
                    ),
                    children: [
                      TileLayer(
                        urlTemplate:
                            "https://tile.openstreetmap.org/{z}/{x}/{y}.png",
                        userAgentPackageName: 'com.example.app',
                      ),
                      MarkerLayer(
                        markers: [
                          Marker(
                            point: LatLng(
                              cakeShop.lat ?? 13.736717,
                              cakeShop.lng ?? 100.523186,
                            ),
                            width: 50,
                            height: 50,
                            child: Icon(
                              Icons.location_pin,
                              color: Colors.red,
                              size: 45,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),

            SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
