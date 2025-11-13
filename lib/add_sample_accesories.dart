import 'package:cloud_firestore/cloud_firestore.dart';

// Run this function once to add sample Laptop & PC Components
Future<void> addSampleComponents() async {
  final FirebaseFirestore firestore = FirebaseFirestore.instance;

  final List<Map<String, dynamic>> components = [
    {
      'name': 'Intel Core i7-12700K',
      'description': '12-Core desktop processor (8P+4E) up to 5.0 GHz. Great for gaming and productivity.',
      'price': 18990.0,
      'imageUrl': 'https://images.unsplash.com/photo-1587202372775-98927b745dd8?w=500',
      'createdAt': FieldValue.serverTimestamp(),
    },
    {
      'name': 'AMD Ryzen 7 7800X3D',
      'description': '8-Core processor with 3D V-Cache technology. Exceptional gaming performance.',
      'price': 24990.0,
      'imageUrl': 'https://images.unsplash.com/photo-1614064641938-3b3b0b847fce?w=500',
      'createdAt': FieldValue.serverTimestamp(),
    },
    {
      'name': 'NVIDIA GeForce RTX 4070',
      'description': '12GB GDDR6X GPU with DLSS 3 for high FPS at 1440p.',
      'price': 34990.0,
      'imageUrl': 'https://images.unsplash.com/photo-1616596878573-758a1a43a3fa?w=500',
      'createdAt': FieldValue.serverTimestamp(),
    },
    {
      'name': 'ASUS TUF Gaming B650-PLUS',
      'description': 'AM5 motherboard with PCIe 5.0, DDR5, and robust VRMs.',
      'price': 12990.0,
      'imageUrl': 'https://images.unsplash.com/photo-1555617117-08d3a7e3f7b4?w=500',
      'createdAt': FieldValue.serverTimestamp(),
    },
    {
      'name': 'Corsair Vengeance 32GB DDR5-6000',
      'description': 'High-performance DDR5 memory kit for next-gen platforms.',
      'price': 8990.0,
      'imageUrl': 'https://images.unsplash.com/photo-1614064548017-7d1e3f08b437?w=500',
      'createdAt': FieldValue.serverTimestamp(),
    },
    {
      'name': 'Samsung 980 PRO 1TB NVMe SSD',
      'description': 'PCIe 4.0 NVMe SSD with blazing fast read/write speeds.',
      'price': 6990.0,
      'imageUrl': 'https://images.unsplash.com/photo-1556647114-9d89f5d3d27b?w=500',
      'createdAt': FieldValue.serverTimestamp(),
    },
    {
      'name': 'Seasonic Focus GX-750 80+ Gold',
      'description': 'Reliable 750W modular PSU with 10-year warranty.',
      'price': 6290.0,
      'imageUrl': 'https://images.unsplash.com/photo-1587202372892-0cb1624f5c82?w=500',
      'createdAt': FieldValue.serverTimestamp(),
    },
    {
      'name': 'NZXT H510 Flow Mid Tower Case',
      'description': 'Airflow-focused chassis with clean design and tempered glass.',
      'price': 4990.0,
      'imageUrl': 'https://images.unsplash.com/photo-1587202372830-2e1a6e42928d?w=500',
      'createdAt': FieldValue.serverTimestamp(),
    },
    {
      'name': 'Noctua NH-D15 Chromax.Black',
      'description': 'Premium dual-tower CPU cooler with quiet operation.',
      'price': 5990.0,
      'imageUrl': 'https://images.unsplash.com/photo-1606814888388-3f0dff78eaef?w=500',
      'createdAt': FieldValue.serverTimestamp(),
    },
    {
      'name': 'Logitech MX Master 3S',
      'description': 'Ergonomic wireless mouse with precise scrolling and multi-device support.',
      'price': 5490.0,
      'imageUrl': 'https://images.unsplash.com/photo-1593642634367-d91a135587b5?w=500',
      'createdAt': FieldValue.serverTimestamp(),
    },
  ];

  print('Adding ${components.length} sample PC components...');

  for (var item in components) {
    await firestore.collection('products').add(item);
    print('Added: ${item['name']}');
  }

  print('✅ All sample PC components added successfully!');
}
