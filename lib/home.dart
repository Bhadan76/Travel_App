import 'package:flutter/material.dart';
import 'loginForm.dart';

final List<Map<String, String>> _trendingPackages = [
  {
    'name': "Cox's Bazar Beach Getaway",
    'image':
        'https://imgs.search.brave.com/AF3eoh_KguA6Ze8Djb4X5GB9dTSA4nPZDDCrGPGnjgE/rs:fit:500:0:1:0/g:ce/aHR0cHM6Ly9tZWRp/YS1jZG4udHJpcGFk/dmlzb3IuY29tL21l/ZGlhL3Bob3RvLW8v/MDYvMTcvOWQvYTEv/Y294LXMtYmF6YXIt/YmVhY2guanBn',
    'duration': '3D / 2N',
    'rating': '4.8',
    'location': "Cox's Bazar",
    'price': '৳ 5,500',
  },
  {
    'name': 'Sundarbans Adventure Tour',
    'image':
        'https://imgs.search.brave.com/gWueFcLysqV-nU7-F4tX8biPAiMdAzuN2E-8DLMHVwI/rs:fit:500:0:1:0/g:ce/aHR0cHM6Ly9pLm5h/dGdlb2ZlLmNvbS9u/L2E1MGY3MjM5LWZm/NmQtNDg3NC05NDQ4/LTI1ZDk0ZDhkMWM4/MC9zdW5kYXJiYW5z/LWJhbmdsYWRlc2gu/anBn',
    'duration': '4D / 3N',
    'rating': '4.6',
    'location': 'Khulna',
    'price': '৳ 7,200',
  },
  {
    'name': 'Sylhet Tea Garden Tour',
    'image':
        'https://imgs.search.brave.com/ug_Xz4XgPio9KZrTl_14Kawp1pz71MpGEmk1-Vg6zEo/rs:fit:500:0:1:0/g:ce/aHR0cHM6Ly9pLnBp/bmltZy5jb20vb3Jp/Z2luYWxzL2RhL2Zi/L2EzL2RhZmJhM2M5/NWU0YzIwNWJhZDZh/ZjgzZTVlMDllMWQ3/LmpwZw',
    'duration': '2D / 1N',
    'rating': '4.7',
    'location': 'Sylhet',
    'price': '৳ 3,800',
  },
  {
    'name': 'Bandarban Hill Trek',
    'image':
        'https://imgs.search.brave.com/yTnUtXZ5_t9utmYw2f73W4B7Dmpuab6YImVFT4RdgpE/rs:fit:500:0:1:0/g:ce/aHR0cHM6Ly90cmF2/ZWxzZXR1LmNvbS9h/cHBzL3VwbG9hZHMv/bmV3X2Rlc3RpbmF0/aW9uc19waG90b3Mv/ZGVzdGluYXRpb24v/MjAyNC8wNi8yOS85/ODNhNTc1MmVmN2Jk/YmY2YjU0NjUxOTdl/MDc5ZTg1Zl8xMDAw/eDEwMDAuanBn',
    'duration': '3D / 2N',
    'rating': '4.5',
    'location': 'Bandarban',
    'price': '৳ 6,000',
  },
  {
    'name': 'Saint Martin Island Escape',
    'image':
        'https://imgs.search.brave.com/AF3eoh_KguA6Ze8Djb4X5GB9dTSA4nPZDDCrGPGnjgE/rs:fit:500:0:1:0/g:ce/aHR0cHM6Ly9tZWRp/YS1jZG4udHJpcGFk/dmlzb3IuY29tL21l/ZGlhL3Bob3RvLW8v/MDYvMTcvOWQvYTEv/Y294LXMtYmF6YXIt/YmVhY2guanBn',
    'duration': '5D / 4N',
    'rating': '4.9',
    'location': 'Teknaf',
    'price': '৳ 9,500',
  },
];

class home extends StatelessWidget {
  const home({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Home",
          style: TextStyle(
            color: Colors.black,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      drawer: Drawer(
        child: ListView(
          children: [
            UserAccountsDrawerHeader(
              accountName: Text("User"),
              accountEmail: Text("user@gmail.com"),
              currentAccountPicture: CircleAvatar(child: Icon(Icons.person)),
            ),
            ListTile(
              leading: Icon(Icons.home),
              title: Text("Home"),
              onTap: () {
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: Icon(Icons.person),
              title: Text("Profile"),
              onTap: () {
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: Icon(Icons.person),
              title: Text("Packages"),
              onTap: () {
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: Icon(Icons.settings),
              title: Text("Settings"),
              onTap: () {
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: Icon(Icons.logout),
              title: Text("Login/Registation"),
              onTap: () {
                Navigator.pushNamed(context, '/login');
              },
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                Image.asset('asset/6.-Sylhet-.webp'),
                Positioned(
                  top: 30,
                  left: 60,
                  child: Text(
                    "Welcome to Travel App",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                Positioned(
                  bottom: 30,
                  left: 10,
                  right: 10,
                  child: Padding(
                    padding: const EdgeInsets.all(0),
                    child: TextField(
                      decoration: InputDecoration(
                        labelText: 'Search',
                        fillColor: Colors.white,
                        filled: true,
                        prefixIcon: Icon(Icons.search),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Text(
                "Popular Places",
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            SizedBox(height: 12),

            //Popular Places items
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12.0),
              child: GridView.builder(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                  childAspectRatio: 0.85,
                ),
                itemCount: 4,
                itemBuilder: (context, index) {
                  final places = [
                    {
                      'name': 'Sylhet',
                      'image':
                          'https://imgs.search.brave.com/ug_Xz4XgPio9KZrTl_14Kawp1pz71MpGEmk1-Vg6zEo/rs:fit:500:0:1:0/g:ce/aHR0cHM6Ly9pLnBp/bmltZy5jb20vb3Jp/Z2luYWxzL2RhL2Zi/L2EzL2RhZmJhM2M5/NWU0YzIwNWJhZDZh/ZjgzZTVlMDllMWQ3/LmpwZw',
                    },
                    {
                      'name': "Cox's Bazar",
                      'image':
                          'https://imgs.search.brave.com/AF3eoh_KguA6Ze8Djb4X5GB9dTSA4nPZDDCrGPGnjgE/rs:fit:500:0:1:0/g:ce/aHR0cHM6Ly9tZWRp/YS1jZG4udHJpcGFk/dmlzb3IuY29tL21l/ZGlhL3Bob3RvLW8v/MDYvMTcvOWQvYTEv/Y294LXMtYmF6YXIt/YmVhY2guanBn',
                    },
                    {
                      'name': 'Bandarban',
                      'image':
                          'https://imgs.search.brave.com/yTnUtXZ5_t9utmYw2f73W4B7Dmpuab6YImVFT4RdgpE/rs:fit:500:0:1:0/g:ce/aHR0cHM6Ly90cmF2/ZWxzZXR1LmNvbS9h/cHBzL3VwbG9hZHMv/bmV3X2Rlc3RpbmF0/aW9uc19waG90b3Mv/ZGVzdGluYXRpb24v/MjAyNC8wNi8yOS85/ODNhNTc1MmVmN2Jk/YmY2YjU0NjUxOTdl/MDc5ZTg1Zl8xMDAw/eDEwMDAuanBn',
                    },
                    {
                      'name': 'Sundarbans',
                      'image':
                          'https://imgs.search.brave.com/gWueFcLysqV-nU7-F4tX8biPAiMdAzuN2E-8DLMHVwI/rs:fit:500:0:1:0/g:ce/aHR0cHM6Ly9pLm5h/dGdlb2ZlLmNvbS9u/L2E1MGY3MjM5LWZm/NmQtNDg3NC05NDQ4/LTI1ZDk0ZDhkMWM4/MC9zdW5kYXJiYW5z/LWJhbmdsYWRlc2gu/anBn',
                    },
                  ];
                  return Card(
                    elevation: 4,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    clipBehavior: Clip.antiAlias,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Expanded(
                          child: Image.network(
                            places[index]['image']!,
                            fit: BoxFit.cover,
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Text(
                            places[index]['name']!,
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
            SizedBox(height: 5),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Text(
                "Trending Packages",
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            SizedBox(height: 10),

            // Trending Packages items
            SizedBox(
              height: 320,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: EdgeInsets.symmetric(horizontal: 12),
                itemCount: _trendingPackages.length,
                itemBuilder: (context, index) {
                  final pkg = _trendingPackages[index];
                  return Container(
                    width: 220,
                    margin: EdgeInsets.only(right: 14),
                    child: Card(
                      elevation: 5,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      clipBehavior: Clip.antiAlias,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Network image with gradient overlay
                          SizedBox(
                            height: 130,
                            width: double.infinity,
                            child: Stack(
                              fit: StackFit.expand,
                              children: [
                                Image.network(pkg['image']!, fit: BoxFit.cover),
                                // Gradient overlay
                                Positioned(
                                  bottom: 0,
                                  left: 0,
                                  right: 0,
                                  child: Container(
                                    height: 40,
                                    decoration: BoxDecoration(
                                      gradient: LinearGradient(
                                        begin: Alignment.bottomCenter,
                                        end: Alignment.topCenter,
                                        colors: [
                                          Colors.black54,
                                          Colors.transparent,
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                                // Duration badge (teal pill, top-right)
                                Positioned(
                                  top: 8,
                                  right: 8,
                                  child: Container(
                                    padding: EdgeInsets.symmetric(
                                      horizontal: 8,
                                      vertical: 4,
                                    ),
                                    decoration: BoxDecoration(
                                      color: Colors.teal,
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: Text(
                                      pkg['duration']!,
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 11,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          // Package name
                          Padding(
                            padding: const EdgeInsets.fromLTRB(10, 10, 10, 0),
                            child: Text(
                              pkg['name']!,
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                              ),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          // Star rating & location with icon
                          Padding(
                            padding: const EdgeInsets.fromLTRB(10, 4, 10, 0),
                            child: Row(
                              children: [
                                Icon(Icons.star, color: Colors.amber, size: 16),
                                SizedBox(width: 4),
                                Text(
                                  pkg['rating']!,
                                  style: TextStyle(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                Spacer(),
                                Icon(
                                  Icons.location_on,
                                  color: Colors.teal,
                                  size: 14,
                                ),
                                SizedBox(width: 2),
                                Text(
                                  pkg['location']!,
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: Colors.grey[600],
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Spacer(),
                          // Price in BDT & teal "Book Now" button
                          Padding(
                            padding: const EdgeInsets.fromLTRB(10, 0, 10, 10),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      pkg['price']!,
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.teal[700],
                                      ),
                                    ),
                                    Text(
                                      'per person',
                                      style: TextStyle(
                                        fontSize: 10,
                                        color: Colors.grey,
                                      ),
                                    ),
                                  ],
                                ),
                                ElevatedButton(
                                  onPressed: () {},
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.teal,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                    padding: EdgeInsets.symmetric(
                                      horizontal: 16,
                                      vertical: 8,
                                    ),
                                  ),
                                  child: Text(
                                    'Book Now',
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
            SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
