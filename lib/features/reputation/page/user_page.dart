import 'package:flutter/material.dart';
import '../../../models/user.dart';

class UserPage extends StatelessWidget {
  final User user;

  const UserPage({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(user.displayName),
        backgroundColor: Colors.orange[800],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 30),
            // 1. Image
            Center(
              child: Hero(
                tag: user.profileImage,
                child: CircleAvatar(
                  radius: 80,
                  backgroundImage: NetworkImage(user.profileImage),
                  backgroundColor: Colors.grey[200],
                ),
              ),
            ),
            
            const SizedBox(height: 20),
            
            // 2. Name
            Text(
              user.displayName,
              style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            
            const SizedBox(height: 30),

            // 3. Details
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  _buildInfoCard(
                    icon: Icons.stars, 
                    color: Colors.orange, 
                    title: 'Reputation', 
                    value: '${user.reputation} points'
                  ),
                  _buildInfoCard(
                    icon: Icons.location_on, 
                    color: Colors.blue, 
                    title: 'Location', 
                    value: user.location
                  ),
                  _buildInfoCard(
                    icon: Icons.calendar_today, 
                    color: Colors.green, 
                    title: 'Joined Date', 
                    value: user.formattedDate 
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoCard({
    required IconData icon, 
    required Color color, 
    required String title, 
    required String value
  }) {
    return Card(
      elevation: 2,
      margin: const EdgeInsets.only(bottom: 15),
      child: ListTile(
        leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration( 
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: color),
        ),
        title: Text(title, style: const TextStyle(color: Colors.grey)),
        subtitle: Text(
          value, 
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black87)
        ),
      ),
    );
  }
}