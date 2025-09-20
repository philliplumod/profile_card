import 'package:flutter/material.dart';

class CustomCard extends StatelessWidget {
  const CustomCard({super.key});

  @override
  Widget build(BuildContext context) {
    final isLargeScreen = MediaQuery.of(context).size.width > 600;
    return Card(
      elevation: 4,
      margin: EdgeInsets.all(isLargeScreen ? 32.0 : 16.0),
      child: Padding(
        padding: EdgeInsets.all(isLargeScreen ? 24.0 : 12.0),
        child: isLargeScreen
            ? _buildHorizontalLayout()
            : _buildVerticalLayout(),
      ),
    );
  }

  Widget _buildHorizontalLayout() {
    return Row(
      children: [
        _buildProfilePicture(true),
        const SizedBox(width: 24),
        Expanded(child: _buildTextContent(true)),
      ],
    );
  }

  Widget _buildVerticalLayout() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _buildProfilePicture(false),
        const SizedBox(height: 20),
        _buildTextContent(false),
      ],
    );
  }

  Widget _buildProfilePicture(bool isLarge) {
    final size = isLarge ? 150.0 : 120.0;
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: Colors.grey[300],
        borderRadius: BorderRadius.circular(size / 2),
      ),
      child: Icon(
        Icons.person,
        size: isLarge ? 80 : 60,
        color: Colors.grey[600],
      ),
    );
  }

  Widget _buildTextContent(bool isLarge) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: isLarge
          ? CrossAxisAlignment.start
          : CrossAxisAlignment.center,
      children: [
        Text(
          'John Doe',
          style: TextStyle(
            fontSize: isLarge ? 24 : 20,
            fontWeight: FontWeight.bold,
          ),
          textAlign: isLarge ? TextAlign.left : TextAlign.center,
        ),
        SizedBox(height: isLarge ? 12 : 8),
        Text(
          'Section A | 3rd Year',
          style: TextStyle(
            fontSize: isLarge ? 18 : 16,
            fontWeight: FontWeight.w600,
            color: Colors.blue[700],
          ),
          textAlign: isLarge ? TextAlign.left : TextAlign.center,
        ),
        SizedBox(height: isLarge ? 8 : 6),
        Text(
          'Computer Science Student passionate about mobile development and creating innovative solutions.',
          style: TextStyle(
            fontSize: isLarge ? 14 : 12,
            color: Colors.grey[600],
          ),
          textAlign: isLarge ? TextAlign.left : TextAlign.center,
        ),
      ],
    );
  }
}
