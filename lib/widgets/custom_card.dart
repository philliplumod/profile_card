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
            ? _buildHorizontalLayout(context)
            : _buildVerticalLayout(context),
      ),
    );
  }

  Widget _buildHorizontalLayout(BuildContext context) {
    return Row(
      children: [
        _buildProfilePicture(true),
        const SizedBox(width: 24),
        Expanded(child: _buildTextContent(context, true)),
      ],
    );
  }

  Widget _buildVerticalLayout(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _buildProfilePicture(false),
        const SizedBox(height: 20),
        _buildTextContent(context, true),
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

  Widget _buildTextContent(BuildContext context, bool isLarge) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: isLarge
          ? CrossAxisAlignment.start
          : CrossAxisAlignment.center,
      children: [
        Text(
          'John Doe',
          style: Theme.of(context).textTheme.titleLarge!,
          textAlign: isLarge ? TextAlign.left : TextAlign.center,
        ),
        SizedBox(height: isLarge ? 12 : 8),
        // if you want to change the color or any other properties of your Text widget, you can use the copyWith() method. Here’s an example of how to do it
        Text(
          'Section A | 3rd Year',
          style: Theme.of(context).textTheme.bodyLarge!.copyWith(
            color: Colors.red,
            fontWeight: FontWeight.bold,
          ),
          textAlign: isLarge ? TextAlign.left : TextAlign.center,
        ),
        SizedBox(height: isLarge ? 8 : 6),
        Text(
          'Computer Science Student passionate about mobile development and creating innovative solutions.',

          style: Theme.of(context).textTheme.bodyMedium!,
          textAlign: isLarge ? TextAlign.left : TextAlign.center,
        ),
      ],
    );
  }
}
