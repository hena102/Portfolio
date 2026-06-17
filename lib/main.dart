import 'package:flutter/material.dart';

void main() {
  runApp(const PortfolioApp());
}

class PortfolioApp extends StatelessWidget {
  const PortfolioApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Hannan Fathima Portfolio',
      theme: ThemeData(
        fontFamily: 'Arial',
      ),
      home: const PortfolioScreen(),
    );
  }
}

class PortfolioScreen extends StatelessWidget {
  const PortfolioScreen({super.key});

  Widget buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(top: 20, bottom: 10),
      child: Text(
        title,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 24,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget buildSkillChip(String skill) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 5, vertical: 5),
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.2),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        skill,
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  Widget buildCard(String title, String subtitle) {
    return Card(
      color: Colors.white.withOpacity(0.15),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      child: ListTile(
        title: Text(
          title,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        subtitle: Text(
          subtitle,
          style: const TextStyle(color: Colors.white70),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFF6A1B9A),
              Color(0xFF8E24AA),
              Color(0xFFAB47BC),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                // Header
                Center(
                  child: Column(
                    children: const [
                      Icon(
                        Icons.engineering,
                        color: Colors.white,
                        size: 90,
                      ),
                      SizedBox(height: 10),
                      Text(
                        "Hanan Fathima",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 32,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 5),
                      Text(
                        "Engineering Student | AI Developer | Automation Enthusiast",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),
                ),

                buildSectionTitle("About Me"),

                const Text(
                  "I am Hanan Fathima, an engineering student passionate about Artificial Intelligence, Automation, and modern technologies. I enjoy building innovative solutions that solve real-world problems and continuously learning new technologies to improve my skills.",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    height: 1.5,
                  ),
                ),

                buildSectionTitle("Skills"),

                Wrap(
                  children: [
                    buildSkillChip("AI Development"),
                    buildSkillChip("Automation"),
                    buildSkillChip("Python"),
                    buildSkillChip("Flutter"),
                    buildSkillChip("Machine Learning"),
                    buildSkillChip("Data Analysis"),
                    buildSkillChip("Problem Solving"),
                    buildSkillChip("UI/UX Design"),
                  ],
                ),

                buildSectionTitle("Education"),

                buildCard(
                  "Bachelor of Engineering",
                  "Currently pursuing Engineering",
                ),

                buildSectionTitle("Projects"),

                buildCard(
                  "AI Chatbot",
                  "Developed an AI-powered chatbot using modern NLP techniques.",
                ),

                buildCard(
                  "Automation System",
                  "Created automated workflows to improve efficiency and productivity.",
                ),

                buildCard(
                  "Flutter Portfolio App",
                  "Designed and developed a responsive personal portfolio application.",
                ),

                buildSectionTitle("Contact"),

                const ListTile(
                  leading: Icon(Icons.email, color: Colors.white),
                  title: Text(
                    "hananfathimathaj@gmail.com",
                    style: TextStyle(color: Colors.white),
                  ),
                ),

                const ListTile(
                  leading: Icon(Icons.phone, color: Colors.white),
                  title: Text(
                    "+91 80899 31584",
                    style: TextStyle(color: Colors.white),
                  ),
                ),

                const SizedBox(height: 20),

                const Center(
                  child: Text(
                    "©️ 2026 Hanan Fathima",
                    style: TextStyle(
                      color: Colors.white70,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}