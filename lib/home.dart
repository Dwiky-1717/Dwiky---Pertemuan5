import 'package:flutter/material.dart';
import 'package:pertemuan5/detail.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Daftar produk teknologi modern (update 2025)
    final List<Map<String, dynamic>> products = [
      {
        "title": "iPhone 16 Pro Max",
        "image":
            "https://tse2.mm.bing.net/th/id/OIP.H_L7JhCV-AEKy-SfM2kmKAEsCo?pid=Api&P=0&h=180",
        "description":
            "iPhone 16 Pro Max hadir dengan chip A18 Pro dan fitur AI generatif baru. "
            "Dibekali layar Super Retina XDR 6.9 inci dan material titanium yang ringan. "
            "Kamera utama 48MP mendukung perekaman video 8K, serta baterai tahan hingga 30 jam."
      },
      {
        "title": "MacBook Air M3",
        "image":
            "https://tse2.mm.bing.net/th/id/OIP.QJYIxFXDqJt-p4tQYsrWfQHaEK?pid=Api&P=0&h=180",
        "description":
            "MacBook Air M3 membawa performa tinggi dengan chip Apple M3 dan GPU 10-core. "
            "Didesain tipis hanya 11.5mm dengan layar Liquid Retina Display 13 inci. "
            "Baterainya mampu bertahan hingga 18 jam, cocok untuk profesional mobile."
      },
      {
        "title": "Samsung Galaxy S24 Ultra",
        "image":
            "https://tse2.mm.bing.net/th/id/OIP.Fh1d1yihxWu9bgzfYUk-HQHaE8?pid=Api&P=0&h=180",
        "description":
            "Galaxy S24 Ultra menonjol dengan kamera 200MP dan fitur Galaxy AI. "
            "Layar Dynamic AMOLED 2X 6.8 inci mendukung refresh rate adaptif 120Hz. "
            "Ditenagai Snapdragon 8 Gen 3 for Galaxy, memberikan performa ekstrem dan efisien."
      },
      {
        "title": "ASUS ROG Zephyrus G14 2025",
        "image":
            "https://tse1.mm.bing.net/th/id/OIP.sXWDxwgD72AIW1hnfTN3rQHaEK?pid=Api&P=0&h=180",
        "description":
            "ROG Zephyrus G14 terbaru hadir dengan prosesor AMD Ryzen AI 9 HX 370 dan GPU RTX 4070. "
            "Layar OLED 14 inci 3K 120Hz membuat pengalaman gaming dan editing makin mulus. "
            "Desain magnesium alloy ringan dengan daya tahan baterai hingga 10 jam."
      },
      {
        "title": "Sony WH-1000XM6",
        "image":
            "https://tse4.mm.bing.net/th/id/OIP.aA0XEPT9NIe7DpkymUhf3gHaHa?pid=Api&P=0&h=180",
        "description":
            "Sony WH-1000XM6 adalah headphone flagship dengan noise cancelling generasi baru. "
            "Dilengkapi chip audio QN2e dan dukungan lossless audio via Bluetooth LE. "
            "Baterai tahan 40 jam dan dapat diisi cepat, 5 menit untuk 5 jam pemakaian."
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Produk Teknologi Modern",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: ListView.builder(
        itemCount: products.length,
        itemBuilder: (context, index) {
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            elevation: 3,
            child: ListTile(
              leading: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.network(
                  products[index]["image"],
                  width: 60,
                  height: 60,
                  fit: BoxFit.cover,
                ),
              ),
              title: Text(
                products[index]["title"],
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
              trailing: const Icon(Icons.chevron_right),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => DetailScreen(
                      productTitle: products[index]["title"],
                      productImage: products[index]["image"],
                      productDescription: products[index]["description"],
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
