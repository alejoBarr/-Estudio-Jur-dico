import 'dart:async';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:youtube_player_iframe/youtube_player_iframe.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // Lista de items para el carrusel (Imagen + Texto)
  final List<Map<String, String>> carouselItems = [
    {
      'image':
          'https://images.unsplash.com/photo-1589829085413-56de8ae18c73?auto=format&fit=crop&q=80&w=2070',
      'title': 'Justicia y Compromiso',
      'subtitle':
          'Defendemos sus derechos con integridad y excelencia profesional.',
    },
    {
      'image':
          'https://images.unsplash.com/photo-1505664194779-8beaceb93744?auto=format&fit=crop&q=80&w=2070',
      'title': 'Experiencia Comprobada',
      'subtitle':
          'Más de 20 años de trayectoria legal respaldan nuestro trabajo.',
    },
    {
      'image':
          'https://images.unsplash.com/photo-1479142506502-19b3a3b7ff33?auto=format&fit=crop&q=80&w=2070',
      'title': 'Atención Personalizada',
      'subtitle':
          'Entendemos que cada caso es único y requiere una estrategia a medida.',
    },
    {
      'image':
          'https://images.unsplash.com/photo-1589216532372-1c2a36790049?auto=format&fit=crop&q=80&w=2070',
      'title': 'Asesoramiento Integral',
      'subtitle':
          'Cubrimos todas las áreas del derecho para brindarle seguridad.',
    },
    {
      'image':
          'https://images.unsplash.com/photo-1556761175-5973dc0f32e7?auto=format&fit=crop&q=80&w=2232',
      'title': 'Soluciones Efectivas',
      'subtitle': 'Negociamos y litigamos para alcanzar sus objetivos.',
    },
  ];

  final GlobalKey _homeKey = GlobalKey();
  final GlobalKey _servicesKey = GlobalKey();
  final GlobalKey _teamKey = GlobalKey();
  final GlobalKey _faqKey = GlobalKey();
  final GlobalKey _videosKey = GlobalKey();
  final GlobalKey _contactKey = GlobalKey();

  late final PageController _pageController = PageController();
  Timer? _carouselTimer;
  int _currentPage = 0;

  @override
  void initState() {
    super.initState();
    _carouselTimer = Timer.periodic(const Duration(seconds: 5), (timer) {
      if (_pageController.hasClients) {
        int nextPage = _currentPage + 1;
        if (nextPage >= carouselItems.length) {
          nextPage = 0;
        }
        _pageController.animateToPage(
          nextPage,
          duration: const Duration(milliseconds: 800),
          curve: Curves.easeInOut,
        );
      }
    });
  }

  @override
  void dispose() {
    _carouselTimer?.cancel();
    _pageController.dispose();
    super.dispose();
  }

  void _scrollToSection(GlobalKey key) {
    Navigator.pop(context); // Cierra el drawer
    Scrollable.ensureVisible(
      key.currentContext!,
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeInOut,
    );
  }

  Future<void> _launchContact(String url) async {
    if (!await launchUrl(Uri.parse(url))) {
      debugPrint('No se pudo abrir $url');
    }
  }

  Future<void> _launchPhone() async {
    final Uri launchUri = Uri(
      scheme: 'tel',
      path: '+5491112345678', // Reemplaza con el número real
    );
    if (!await launchUrl(launchUri)) {
      debugPrint('No se pudo realizar la llamada');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: const BoxDecoration(color: Color(0xFF1A237E)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  // --- SECTOR LOGO DRAWER ---
                  Container(
                    height: 80,
                    width: 80,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.white,
                      border: Border.all(color: Colors.white, width: 2),
                      // Aquí cargarás tu imagen futura. Por ahora usamos un icono.
                      // image: DecorationImage(image: AssetImage('assets/logo.png')),
                    ),
                    child: const Icon(
                      Icons.balance,
                      size: 40,
                      color: Color(0xFF1A237E),
                    ),
                  ),
                  // --------------------------
                  const SizedBox(height: 10),
                  const Text(
                    'Estudio Jurídico',
                    style: TextStyle(color: Colors.white, fontSize: 24),
                  ),
                ],
              ),
            ),
            ListTile(
              leading: const Icon(Icons.home),
              title: const Text('Inicio'),
              onTap: () => _scrollToSection(_homeKey),
            ),
            ListTile(
              leading: const Icon(Icons.gavel),
              title: const Text('Áreas de Práctica'),
              onTap: () => _scrollToSection(_servicesKey),
            ),
            ListTile(
              leading: const Icon(Icons.people),
              title: const Text('Nuestro Equipo'),
              onTap: () => _scrollToSection(_teamKey),
            ),
            ListTile(
              leading: const Icon(Icons.question_answer),
              title: const Text('Preguntas Frecuentes'),
              onTap: () => _scrollToSection(_faqKey),
            ),
            ListTile(
              leading: const Icon(Icons.video_library),
              title: const Text('Videos'),
              onTap: () => _scrollToSection(_videosKey),
            ),
            ListTile(
              leading: const Icon(Icons.contact_phone),
              title: const Text('Contacto'),
              onTap: () => _scrollToSection(_contactKey),
            ),
          ],
        ),
      ),
      appBar: AppBar(
        // --- SECTOR LOGO APPBAR ---
        title: Row(
          children: [
            const CircleAvatar(
              backgroundColor: Colors.white,
              radius: 18,
              // Futuro logo pequeño: backgroundImage: AssetImage('assets/logo_small.png'),
              child: Icon(Icons.balance, size: 20, color: Color(0xFF1A237E)),
            ),
            const SizedBox(width: 12),
            const Text('Estudio Jurídico'),
          ],
        ),
        // --------------------------
        backgroundColor: const Color(0xFF1A237E),
        foregroundColor: Colors.white,
      ),
      floatingActionButton: const WhatsAppFAB(),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Carrusel de imágenes
            SizedBox(
              key: _homeKey,
              height: 500, // Altura incrementada para mayor impacto
              child: PageView.builder(
                controller: _pageController,
                onPageChanged: (index) {
                  setState(() {
                    _currentPage = index;
                  });
                },
                itemCount: carouselItems.length,
                itemBuilder: (context, index) {
                  final item = carouselItems[index];
                  return Stack(
                    fit: StackFit.expand,
                    children: [
                      Image.network(
                        item['image'] ?? '',
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) =>
                            const Center(child: Icon(Icons.error)),
                      ),
                      // Overlay oscuro para mejorar lectura de texto
                      Container(color: Colors.black.withValues(alpha: 0.4)),
                      Center(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 20.0),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                item['title']!,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 42,
                                  fontWeight: FontWeight.bold,
                                  shadows: [
                                    Shadow(
                                      offset: Offset(2, 2),
                                      blurRadius: 4,
                                      color: Colors.black,
                                    ),
                                  ],
                                ),
                                textAlign: TextAlign.center,
                              ),
                              const SizedBox(height: 16),
                              Text(
                                item['subtitle']!,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 20,
                                  shadows: [
                                    Shadow(
                                      offset: Offset(1, 1),
                                      blurRadius: 3,
                                      color: Colors.black,
                                    ),
                                  ],
                                ),
                                textAlign: TextAlign.center,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),

            // Sección de Bienvenida
            Container(
              padding: const EdgeInsets.all(32.0),
              color: Colors.grey[100],
              child: Column(
                children: [
                  Text(
                    'Bienvenidos a nuestro Estudio',
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      color: const Color(0xFF1A237E),
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Comprometidos con la defensa de sus derechos y la excelencia en servicios legales.',
                    style: TextStyle(fontSize: 18),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 24),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      ElevatedButton.icon(
                        icon: const FaIcon(FontAwesomeIcons.whatsapp),
                        label: const Text('WhatsApp'),
                        onPressed: () =>
                            _launchContact('https://wa.me/5491199999999'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF25D366),
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 16,
                          ),
                        ),
                      ),
                      const SizedBox(width: 16),
                      ElevatedButton.icon(
                        icon: const Icon(Icons.phone),
                        label: const Text('Llamar'),
                        onPressed: _launchPhone,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF1A237E),
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 16,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // Sección: Por qué elegirnos
            Container(
              padding: const EdgeInsets.symmetric(vertical: 48, horizontal: 24),
              child: Column(
                children: [
                  Text(
                    '¿Por qué elegirnos?',
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      color: const Color(0xFF1A237E),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 32),
                  Wrap(
                    spacing: 30,
                    runSpacing: 30,
                    alignment: WrapAlignment.center,
                    children: [
                      _buildFeatureItem(
                        Icons.history,
                        'Trayectoria',
                        'Amplia experiencia en litigios complejos y resolución de conflictos.',
                      ),
                      _buildFeatureItem(
                        Icons.handshake,
                        'Confianza',
                        'Relaciones duraderas basadas en la transparencia y honestidad.',
                      ),
                      _buildFeatureItem(
                        Icons.gavel,
                        'Resultados',
                        'Un enfoque orientado a obtener la mejor resolución para su caso.',
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // Áreas de Práctica
            Padding(
              key: _servicesKey,
              padding: const EdgeInsets.all(32.0),
              child: Column(
                children: [
                  Text(
                    'Nuestras Áreas de Práctica',
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      color: const Color(0xFF1A237E),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 32),
                  Wrap(
                    spacing: 20,
                    runSpacing: 20,
                    alignment: WrapAlignment.center,
                    children: [
                      _buildServiceCard(Icons.gavel, 'Derecho Civil'),
                      _buildServiceCard(Icons.family_restroom, 'Familia'),
                      _buildServiceCard(Icons.work, 'Laboral'),
                      _buildServiceCard(Icons.business, 'Comercial'),
                    ],
                  ),
                ],
              ),
            ),

            // Sección de Equipo
            Container(
              key: _teamKey,
              color: Colors.grey[50],
              padding: const EdgeInsets.all(32.0),
              child: Column(
                children: [
                  Text(
                    'Nuestro Equipo',
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      color: const Color(0xFF1A237E),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 32),
                  Wrap(
                    spacing: 20,
                    runSpacing: 20,
                    alignment: WrapAlignment.center,
                    children: [
                      _buildTeamCard(
                        'Dr. Juan Pérez',
                        'Socio Fundador',
                        'https://images.pexels.com/photos/220453/pexels-photo-220453.jpeg?auto=compress&cs=tinysrgb&w=1260&h=750&dpr=1',
                      ),
                      _buildTeamCard(
                        'Dra. María González',
                        'Derecho Civil',
                        'https://images.pexels.com/photos/774909/pexels-photo-774909.jpeg?auto=compress&cs=tinysrgb&w=1260&h=750&dpr=1',
                      ),
                      _buildTeamCard(
                        'Dr. Carlos López',
                        'Derecho Laboral',
                        'https://images.pexels.com/photos/937481/pexels-photo-937481.jpeg?auto=compress&cs=tinysrgb&w=1260&h=750&dpr=1',
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // Sección: Testimonios
            Container(
              color: Colors.blue[50],
              padding: const EdgeInsets.symmetric(vertical: 48, horizontal: 24),
              child: Column(
                children: [
                  Text(
                    'Lo que dicen nuestros clientes',
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      color: const Color(0xFF1A237E),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 32),
                  Wrap(
                    spacing: 20,
                    runSpacing: 20,
                    alignment: WrapAlignment.center,
                    children: [
                      _buildTestimonialCard(
                        'Excelente atención y profesionalismo. Resolvieron mi caso laboral muy rápido.',
                        'Carlos M.',
                      ),
                      _buildTestimonialCard(
                        'Me sentí muy acompañada durante todo el proceso de divorcio. Muy humanos.',
                        'Laura S.',
                      ),
                      _buildTestimonialCard(
                        'Gran equipo de abogados. Claridad y honestidad desde la primera consulta.',
                        'Roberto F.',
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // Sección de Preguntas Frecuentes
            Padding(
              key: _faqKey,
              padding: const EdgeInsets.all(32.0),
              child: Column(
                children: [
                  Text(
                    'Preguntas Frecuentes',
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      color: const Color(0xFF1A237E),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 20),
                  _buildFAQTile(
                    '¿La primera consulta es gratuita?',
                    'Sí, ofrecemos una primera consulta de evaluación sin cargo.',
                  ),
                  _buildFAQTile(
                    '¿Qué documentación debo llevar?',
                    'Depende del caso, pero generalmente DNI y documentación relacionada al conflicto.',
                  ),
                  _buildFAQTile(
                    '¿Atienden urgencias?',
                    'Sí, disponemos de un número de guardia para urgencias penales.',
                  ),
                ],
              ),
            ),

            // Sección de Videos (Restaurada)
            Padding(
              key: _videosKey,
              padding: const EdgeInsets.all(32.0),
              child: Column(
                children: [
                  Text(
                    'Nuestros Videos',
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      color: const Color(0xFF1A237E),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 32),
                  Wrap(
                    spacing: 20,
                    runSpacing: 20,
                    alignment: WrapAlignment.center,
                    children: [
                      VideoCard(videoId: 'rUWxSEwctDw', title: 'Presentación'),
                      VideoCard(
                        videoId: '5MGXW70R7pY',
                        title: 'Derecho Laboral',
                      ),
                      VideoCard(videoId: 'tO01J-M3g0U', title: 'Accidentes'),
                    ],
                  ),
                ],
              ),
            ),

            // Nuestra Oficina (Mapa)
            Container(
              key: _contactKey,
              padding: const EdgeInsets.all(32.0),
              color: Colors.grey[100],
              child: Column(
                children: [
                  Text(
                    'Nuestra Oficina',
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      color: const Color(0xFF1A237E),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Av. Corrientes 1234, CABA, Argentina',
                    style: TextStyle(fontSize: 16),
                  ),
                  const SizedBox(height: 24),
                  ElevatedButton.icon(
                    icon: const Icon(Icons.map),
                    label: const Text('Ver en Mapa'),
                    onPressed: () =>
                        _launchContact('https://goo.gl/maps/4Zp8z'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF1A237E),
                      foregroundColor: Colors.white,
                    ),
                  ),
                ],
              ),
            ),

            // Formulario de Contacto
            Padding(
              padding: const EdgeInsets.all(32.0),
              child: Column(
                children: [
                  Text(
                    'Envíenos su Consulta',
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      color: const Color(0xFF1A237E),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 24),
                  const TextField(
                    decoration: InputDecoration(
                      labelText: 'Nombre Completo',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 16),
                  const TextField(
                    decoration: InputDecoration(
                      labelText: 'Email',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 16),
                  const TextField(
                    decoration: InputDecoration(
                      labelText: 'Mensaje',
                      border: OutlineInputBorder(),
                    ),
                    maxLines: 4,
                  ),
                  const SizedBox(height: 24),
                  ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF1A237E),
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 48,
                        vertical: 16,
                      ),
                    ),
                    child: const Text('ENVIAR'),
                  ),
                ],
              ),
            ),

            // Footer
            Container(
              color: const Color(0xFF1A237E),
              padding: const EdgeInsets.all(24),
              child: Column(
                children: [
                  const Text(
                    '© 2026 Estudio Jurídico. Todos los derechos reservados.',
                    style: TextStyle(color: Colors.white),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      IconButton(
                        icon: const FaIcon(
                          FontAwesomeIcons.facebook,
                          color: Colors.white,
                        ),
                        onPressed: () =>
                            _launchContact('https://www.facebook.com/'),
                      ),
                      IconButton(
                        icon: const FaIcon(
                          FontAwesomeIcons.instagram,
                          color: Colors.white,
                        ),
                        onPressed: () =>
                            _launchContact('https://www.instagram.com/'),
                      ),
                      IconButton(
                        icon: const FaIcon(
                          FontAwesomeIcons.linkedin,
                          color: Colors.white,
                        ),
                        onPressed: () =>
                            _launchContact('https://www.linkedin.com/'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildServiceCard(IconData icon, String title) {
    return Card(
      elevation: 4,
      child: Container(
        width: 150,
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Icon(icon, size: 48, color: const Color(0xFF1A237E)),
            const SizedBox(height: 8),
            Text(
              title,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTeamCard(String name, String role, String imageUrl) {
    return Card(
      elevation: 3,
      child: Container(
        width: 200,
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            CircleAvatar(radius: 40, backgroundImage: NetworkImage(imageUrl)),
            const SizedBox(height: 12),
            Text(
              name,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            Text(role, style: TextStyle(color: Colors.grey[600])),
          ],
        ),
      ),
    );
  }

  Widget _buildFAQTile(String question, String answer) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: ExpansionTile(
        title: Text(
          question,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        children: [
          Padding(padding: const EdgeInsets.all(16.0), child: Text(answer)),
        ],
      ),
    );
  }

  Widget _buildFeatureItem(IconData icon, String title, String description) {
    return Container(
      width: 280,
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Icon(icon, size: 48, color: const Color(0xFF1A237E)),
          const SizedBox(height: 16),
          Text(
            title,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 8),
          Text(
            description,
            style: TextStyle(color: Colors.grey[700], fontSize: 16),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildTestimonialCard(String quote, String author) {
    return Card(
      elevation: 2,
      margin: const EdgeInsets.all(8),
      child: Container(
        width: 300,
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            const Icon(Icons.format_quote, size: 32, color: Colors.grey),
            const SizedBox(height: 12),
            Text(
              '"$quote"',
              style: const TextStyle(fontSize: 16, fontStyle: FontStyle.italic),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            Text(
              '- $author',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}

class VideoCard extends StatefulWidget {
  final String videoId;
  final String title;

  const VideoCard({super.key, required this.videoId, required this.title});

  @override
  State<VideoCard> createState() => _VideoCardState();
}

class _VideoCardState extends State<VideoCard> {
  late final YoutubePlayerController _controller;

  @override
  void initState() {
    super.initState();
    _controller = YoutubePlayerController.fromVideoId(
      videoId: widget.videoId,
      autoPlay: false,
      params: const YoutubePlayerParams(showFullscreenButton: true),
    );
  }

  @override
  void dispose() {
    _controller.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      child: SizedBox(
        width: 300,
        child: Column(
          children: [
            YoutubePlayer(controller: _controller, aspectRatio: 16 / 9),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Text(
                widget.title,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class WhatsAppFAB extends StatefulWidget {
  const WhatsAppFAB({super.key});

  @override
  State<WhatsAppFAB> createState() => _WhatsAppFABState();
}

class _WhatsAppFABState extends State<WhatsAppFAB>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);

    _scaleAnimation = Tween<double>(
      begin: 1.0,
      end: 1.15,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ScaleTransition(
      scale: _scaleAnimation,
      child: FloatingActionButton(
        onPressed: () async {
          const url = 'https://wa.me/5491112345678';
          if (!await launchUrl(Uri.parse(url))) {
            debugPrint('No se pudo abrir $url');
          }
        },
        backgroundColor: const Color(0xFF25D366),
        tooltip: 'Contactar por WhatsApp',
        child: const FaIcon(
          FontAwesomeIcons.whatsapp,
          color: Colors.white,
          size: 32,
        ),
      ),
    );
  }
}
