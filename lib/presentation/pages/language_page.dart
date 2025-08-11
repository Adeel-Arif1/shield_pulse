import 'package:flutter/material.dart';
import 'package:shield_pulse/core/constants.dart';

class LanguagePage extends StatefulWidget {
  const LanguagePage({super.key});

  @override
  State<LanguagePage> createState() => _LanguagePageState();
}

class _LanguagePageState extends State<LanguagePage> {
  String _selectedLanguage = 'Hindi'; // Default selection

  final Map<String, String> _languages = {
    'Hindi': 'assets/flags/in.png', // Replace with actual flag asset paths
    'English': 'assets/flags/gb.png',
    'Indonesian': 'assets/flags/id.png',
    'African': 'assets/flags/za.png', // Using South Africa flag as a placeholder
    'Spanish': 'assets/flags/es.png',
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          color: Color(0xFF0A0F24),
          image: DecorationImage(
            image: AssetImage('assets/pattern.png'), // Add a dotted pattern asset
            fit: BoxFit.cover,
            colorFilter: ColorFilter.mode(
              Colors.black26,
              BlendMode.darken,
            ),
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Header
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Select Language',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    ElevatedButton(
                      onPressed: () {
                        // Add apply logic here (e.g., save selected language)
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Language Applied!')),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: primaryColor,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      child: const Text('Apply'),
                    ),
                  ],
                ),
              ),
              // Language List
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  itemCount: _languages.length,
                  itemBuilder: (context, index) {
                    final language = _languages.keys.elementAt(index);
                    final flagAsset = _languages[language];
                    return LanguageItem(
                      flagAsset: flagAsset!,
                      language: language,
                      isSelected: _selectedLanguage == language,
                      onTap: () {
                        setState(() {
                          _selectedLanguage = language;
                        });
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Custom Widget for Language Item
class LanguageItem extends StatelessWidget {
  final String flagAsset;
  final String language;
  final bool isSelected;
  final VoidCallback onTap;

  const LanguageItem({
    super.key,
    required this.flagAsset,
    required this.language,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 8.0),
        padding: const EdgeInsets.all(12.0),
        decoration: BoxDecoration(
          color: Colors.blue.withOpacity(0.2),
          borderRadius: BorderRadius.circular(12),
          border: isSelected
              ? Border.all(color: Colors.blue, width: 2)
              : null,
        ),
        child: Row(
          children: [
            CircleAvatar(
              radius: 20,
              backgroundImage: AssetImage(flagAsset),
            ),
            const SizedBox(width: 16),
            Text(
              language,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 18,
              ),
            ),
            const Spacer(),
            Radio<String>(
              value: language,
              groupValue: language,
              onChanged: (value) => onTap(),
              activeColor: Colors.blue,
            ),
          ],
        ),
      ),
    );
  }
}