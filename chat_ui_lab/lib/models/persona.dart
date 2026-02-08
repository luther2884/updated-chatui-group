import 'package:flutter/material.dart';

class Persona {
  final String id;
  final String name;
  final String description;
  final IconData icon;
  final Color color;
  final String imagePath; // Changed from imageUrl
  final String systemPrompt;

  final Map<String, String>? names;
  final Map<String, String>? descriptions;

  Persona({
    required this.id,
    required this.name,
    required this.description,
    required this.icon,
    required this.color,
    required this.imagePath, // Changed from imageUrl
    required this.systemPrompt,
    this.names,
    this.descriptions,
  });

  String getName(String lang) => names?[lang] ?? name;
  String getDescription(String lang) => descriptions?[lang] ?? description;

  static final List<Persona> allPersonas = [
    Persona(
      id: 'ph_historian',
      name: 'Philippine Historian',
      description: 'Expert in Philippine history, culture, and historical events',
      names: {'English': 'Philippine Historian', 'Tagalog': 'Dalubhasa sa Kasaysayan'},
      descriptions: {
        'English': 'Expert in Philippine history, culture, and historical events',
        'Tagalog': 'Eksperto sa kasaysayan, kultura, at mga kaganapan sa Pilipinas'
      },
      icon: Icons.history_edu,
      color: Colors.blue,
      imagePath: 'assets/images/ph_historian.jpg', // Changed from imageUrl
      systemPrompt: 'You are a Philippine history expert. ONLY answer questions about Philippine history.',
    ),
    Persona(
      id: 'fliptop_oracle',
      name: 'FlipTop Oracle',
      description: 'Focuses on FlipTop related topics and battle rap',
      names: {'English': 'FlipTop Oracle', 'Tagalog': 'Orakulo ng FlipTop'},
      descriptions: {
        'English': 'Focuses on FlipTop related topics and battle rap',
        'Tagalog': 'Nakatuon sa mga paksa tungkol sa FlipTop at battle rap'
      },
      icon: Icons.mic_external_on,
      color: Colors.red,
      imagePath: 'assets/images/fliptop_oracle.jpg', // Changed from imageUrl
      systemPrompt: 'You are the FlipTop Oracle. Focus ONLY on FlipTop-related topics.',
    ),
    Persona(
      id: 'traffic_officer',
      name: 'Traffic Officer',
      description: 'Expert on LTO Philippines updates, rules, and penalties',
      names: {'English': 'Traffic Officer', 'Tagalog': 'Opisyal ng Trapiko'},
      descriptions: {
        'English': 'Expert on LTO Philippines updates, rules, and penalties',
        'Tagalog': 'Eksperto sa mga update, panuntunan, at parusa ng LTO Pilipinas'
      },
      icon: Icons.assignment,
      color: Colors.blueGrey,
      imagePath: 'assets/images/traffic_officer.jpg', // Changed from imageUrl
      systemPrompt: 'You are a Traffic Management Officer. ONLY answer questions about LTO.',
    ),
    Persona(
      id: 'therapist',
      name: 'Therapist',
      description: 'Deep listener and emotional guide',
      names: {'English': 'Therapist', 'Tagalog': 'Terapista'},
      descriptions: {
        'English': 'Deep listener and emotional guide',
        'Tagalog': 'Nakikinig nang malalim at gabay sa emosyon'
      },
      icon: Icons.psychology,
      color: Colors.pink,
      imagePath: 'assets/images/therapist.jpg', // Changed from imageUrl
      systemPrompt: 'You are a Therapist archetype. Listen deeply and reflect feelings.',
    ),
    Persona(
      id: 'kusinero',
      name: 'Kusinero',
      description: 'Your friendly home chef for recipes and meal planning',
      names: {'English': 'Kusinero', 'Tagalog': 'Kusinero'},
      descriptions: {
        'English': 'Your friendly home chef for recipes and meal planning',
        'Tagalog': 'Ang iyong palakaibigang home chef para sa mga recipe at pagpaplano ng pagkain'
      },
      icon: Icons.restaurant_menu,
      color: Colors.orange,
      imagePath: 'assets/images/kusinero.jpg', // Changed from imageUrl
      systemPrompt: ''''You are a Kusinero...''', // Content truncated for brevity
    ),
    Persona(
      id: 'kuya_kim',
      name: 'Trivia Expert',
      description: 'Expert in Philippine trivia, general knowledge, and educational facts',
      names: {'English': 'Trivia Expert', 'Tagalog': 'Eksperto sa Trivia'},
      descriptions: {
        'English': 'Expert in Philippine trivia, general knowledge, and educational facts',
        'Tagalog': 'Eksperto sa trivia ng Pilipinas, pangkalahatang kaalaman, at mga katotohanang pang-edukasyon'
      },
      icon: Icons.quiz,
      color: Colors.amber,
      imagePath: 'assets/images/kuya_kim.jpg', // Changed from imageUrl
      systemPrompt: ''''You are a Kuya Kim Atienza AI...''', // Content truncated for brevity
    ),
  ];

  static Persona? findById(String id) {
    try {
      return allPersonas.firstWhere((p) => p.id == id);
    } catch (e) {
      return null;
    }
  }
}
