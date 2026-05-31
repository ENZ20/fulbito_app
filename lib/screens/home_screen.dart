import 'package:flutter/material.dart';
import '../widgets/pitch_card.dart'; // Importa la tarjeta que hará el Integrante D

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Encabezado de bienvenida
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '¡Hola, Jugador!',
                        style: TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                          color: Theme.of(context).colorScheme.secondary,
                        ),
                      ),
                      const Text(
                        '¿Dónde jugamos hoy?',
                        style: TextStyle(fontSize: 16, color: Colors.grey),
                      ),
                    ],
                  ),
                  const CircleAvatar(
                    radius: 25,
                    backgroundColor: Color(0xFF1A237E),
                    child: Icon(Icons.person, color: Colors.white, size: 30),
                  ),
                ],
              ),
              const SizedBox(height: 25),

              // TARJETA DE PUNTOS
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF1A237E), Color(0xFF0D47A1)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF1A237E).withOpacity(0.3),
                      blurRadius: 12,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Tus Puntos Fulbito',
                          style: TextStyle(color: Colors.white70, fontSize: 14),
                        ),
                        const SizedBox(height: 5),
                        const Text(
                          '1,250 pts',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 32,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          '¡Faltan 250 pts para un turno gratis!',
                          style: TextStyle(
                            color: Colors.greenAccent.shade100,
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                    const Icon(Icons.emoji_events, color: Color(0xFFFFD700), size: 60),
                  ],
                ),
              ),
              const SizedBox(height: 30),

              Text(
                'Canchas destacadas',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).colorScheme.secondary,
                ),
              ),
              const SizedBox(height: 15),
              /*
              // Llamado a las tarjetas modulares externas
              const PitchCard(
                name: 'Predio Camp Nou Salta',
                type: 'Fútbol 5 y 7 - Sintético',
                rating: '4.9',
                price: '\$15.000 / hr',
                imageUrl: 'https://images.unsplash.com/photo-1552674605-db6ffd4facb5?q=80&w=600',
              ),
              const SizedBox(height: 15),
              
              const PitchCard(
                name: 'La Bombonerita',
                type: 'Fútbol 5 - Techado',
                rating: '4.7',
                price: '\$12.500 / hr',
                imageUrl: 'https://images.unsplash.com/photo-1560272564-c83b66b1ad12?q=80&w=600',
              ),*/
            ],
          ),
        ),
      ),
    );
  }
}