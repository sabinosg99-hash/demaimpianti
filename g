<!DOCTYPE html>
<html lang="it">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Dema Impianti - Impianti Elettrici Professionali</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <script>
        tailwind.config = {
            theme: {
                extend: {
                    colors: {
                        'orange-custom': '#ff8c42',
                        'blue-custom': '#4a90e2'
                    },
                    animation: {
                        'fade-in': 'fadeIn 0.8s ease-out',
                        'slide-up': 'slideUp 0.6s ease-out',
                        'slide-down': 'slideDown 0.6s ease-out',
                        'slide-left': 'slideLeft 0.8s ease-out',
                        'slide-right': 'slideRight 0.8s ease-out',
                        'float': 'float 3s ease-in-out infinite',
                        'bounce-slow': 'bounce 2s infinite',
                        'pulse-slow': 'pulse 3s infinite',
                        'wiggle': 'wiggle 1s ease-in-out infinite',
                        'rotate-slow': 'rotate 8s linear infinite',
                        'scale-up': 'scaleUp 0.5s ease-out',
                        'glow': 'glow 2s ease-in-out infinite alternate'
                    }
                }
            }
        }
    </script>
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800;900&display=swap" rel="stylesheet">
    <style>
        * {
            font-family: 'Inter', sans-serif;
        }
        
        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(30px); }
            to { opacity: 1; transform: translateY(0); }
        }
        
        @keyframes slideUp {
            from { opacity: 0; transform: translateY(50px); }
            to { opacity: 1; transform: translateY(0); }
        }
        
        @keyframes slideDown {
            from { opacity: 0; transform: translateY(-50px); }
            to { opacity: 1; transform: translateY(0); }
        }
        
        @keyframes slideLeft {
            from { opacity: 0; transform: translateX(50px); }
            to { opacity: 1; transform: translateX(0); }
        }
        
        @keyframes slideRight {
            from { opacity: 0; transform: translateX(-50px); }
            to { opacity: 1; transform: translateX(0); }
        }
        
        @keyframes float {
            0%, 100% { transform: translateY(0px); }
            50% { transform: translateY(-15px); }
        }
        
        @keyframes wiggle {
            0%, 7% { transform: rotateZ(0); }
            15% { transform: rotateZ(-15deg); }
            20% { transform: rotateZ(10deg); }
            25% { transform: rotateZ(-10deg); }
            30% { transform: rotateZ(6deg); }
            35% { transform: rotateZ(-4deg); }
            40%, 100% { transform: rotateZ(0); }
        }
        
        @keyframes scaleUp {
            from { transform: scale(0.8); opacity: 0; }
            to { transform: scale(1); opacity: 1; }
        }
        
        @keyframes glow {
            from { box-shadow: 0 0 20px rgba(239, 120, 27, 0.4); }
            to { box-shadow: 0 0 40px rgba(239, 120, 27, 0.8), 0 0 60px rgba(22, 65, 148, 0.4); }
        }
        
        .gradient-text {
            background: linear-gradient(135deg, #164194 0%, #ef781b 100%);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
        }
        
        .gradient-bg {
            background: linear-gradient(135deg, #164194 0%, #ef781b 100%);
        }
        
        .glass-effect {
            background: rgba(255, 255, 255, 0.1);
            backdrop-filter: blur(10px);
            border: 1px solid rgba(255, 255, 255, 0.2);
        }
        
        .service-card {
            transition: all 0.4s cubic-bezier(0.4, 0, 0.2, 1);
        }
        
        .service-card:hover {
            transform: translateY(-10px) scale(1.02);
            box-shadow: 0 25px 50px rgba(0,0,0,0.15);
        }
        
        .animate-on-scroll {
            opacity: 0;
            transform: translateY(50px);
            transition: all 1s cubic-bezier(0.4, 0, 0.2, 1);
        }
        
        .animate-on-scroll.visible {
            opacity: 1;
            transform: translateY(0);
        }
        
        .hover-lift {
            transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
        }
        
        .hover-lift:hover {
            transform: translateY(-8px) scale(1.02);
            box-shadow: 0 20px 40px rgba(0,0,0,0.15);
        }
        
        .pulse-glow {
            animation: glow 2s ease-in-out infinite alternate;
        }
        
        .typing-animation {
            overflow: hidden;
            border-right: 3px solid #ef781b;
            white-space: nowrap;
            animation: typing 3s steps(40, end), blink-caret 0.75s step-end infinite;
        }
        
        @keyframes typing {
            from { width: 0; }
            to { width: 100%; }
        }
        
        @keyframes blink-caret {
            from, to { border-color: transparent; }
            50% { border-color: #ef781b; }
        }
        
        .parallax {
            transform: translateZ(0);
            transition: transform 0.1s ease-out;
        }
        
        .floating-elements {
            position: absolute;
            width: 100%;
            height: 100%;
            overflow: hidden;
            pointer-events: none;
        }
        
        .animated-bg {
            background: linear-gradient(-45deg, #164194, #ef781b, #164194, #ef781b);
            background-size: 400% 400%;
            animation: gradientShift 15s ease infinite;
        }
        
        @keyframes gradientShift {
            0% { background-position: 0% 50%; }
            50% { background-position: 100% 50%; }
            100% { background-position: 0% 50%; }
        }
        
        .floating-icon {
            position: absolute;
            opacity: 0.1;
            animation: float 6s ease-in-out infinite;
        }
        
        .floating-icon:nth-child(1) { top: 10%; left: 10%; animation-delay: 0s; }
        .floating-icon:nth-child(2) { top: 20%; right: 10%; animation-delay: 1s; }
        .floating-icon:nth-child(3) { bottom: 30%; left: 15%; animation-delay: 2s; }
        .floating-icon:nth-child(4) { bottom: 10%; right: 20%; animation-delay: 3s; }
        
        .counter {
            font-variant-numeric: tabular-nums;
        }
        
        .nav-link {
            position: relative;
            overflow: hidden;
        }
        
        .nav-link::after {
            content: '';
            position: absolute;
            bottom: 0;
            left: -100%;
            width: 100%;
            height: 2px;
            background: linear-gradient(90deg, #164194, #ef781b);
            transition: left 0.3s ease;
        }
        
        .nav-link:hover::after {
            left: 0;
        }
        
        .scroll-indicator {
            position: fixed;
            top: 0;
            left: 0;
            width: 0%;
            height: 4px;
            background: linear-gradient(90deg, #164194, #ef781b);
            z-index: 9999;
            transition: width 0.1s ease;
        }
    </style>
</head>
<body class="bg-white text-gray-900 overflow-x-hidden">
    
    <!-- Scroll Progress Indicator -->
    <div class="scroll-indicator"></div>
    
    <!-- Navigation -->
    <nav class="fixed top-0 w-full bg-gradient-to-r from-blue-custom/20 via-orange-custom/15 to-blue-custom/25 backdrop-blur-md shadow-lg z-50 animate-slide-down">
        <div class="container mx-auto px-6 py-4">
            <div class="flex items-center justify-between">
                <!-- Left Side: Logo -->
                <div class="flex items-center">
                    <img src="https://lh3.googleusercontent.com/d/1aEnH8q8aXk9K3i_lhgkaaPiPqI_4qkoC" 
                         alt="Dema Impianti Logo" 
                         class="h-12 w-auto object-contain hover:scale-110 transition-transform duration-300"
                         onerror="this.src=''; this.alt='DEMA';">
                </div>
                
                <!-- Right Side: Navigation + Menu Button -->
                <div class="flex items-center space-x-8">
                    <!-- Navigation Links (Desktop) -->
                    <div class="hidden md:flex space-x-8">
                        <a href="#home" class="nav-link text-gray-700 hover:text-blue-custom transition-colors duration-300 font-medium">Home</a>
                        <a href="#servizi" class="nav-link text-gray-700 hover:text-blue-custom transition-colors duration-300 font-medium">Servizi</a>
                        <a href="#chi-siamo" class="nav-link text-gray-700 hover:text-blue-custom transition-colors duration-300 font-medium">Chi Siamo</a>
                        <a href="#preventivo" class="nav-link text-gray-700 hover:text-blue-custom transition-colors duration-300 font-medium">Preventivo</a>
                        <a href="#contatti" class="nav-link text-gray-700 hover:text-blue-custom transition-colors duration-300 font-medium">Contatti</a>
                    </div>
                    
                    <!-- Mobile Menu Button -->
                    <button id="mobile-menu-btn" class="md:hidden bg-gradient-to-r from-blue-custom to-orange-custom text-white p-3 rounded-full hover:shadow-xl transition-all duration-300 transform hover:scale-105">
                        <i class="fas fa-bars text-lg"></i>
                    </button>
                </div>
            </div>
        </div>
        
        <!-- Mobile Menu Dropdown -->
        <div id="mobile-menu" class="md:hidden absolute top-full right-0 w-80 bg-white shadow-2xl rounded-b-2xl border-t-4 border-gradient-to-r from-blue-custom to-orange-custom opacity-0 invisible transform translate-y-2 transition-all duration-300 z-50">
            <div class="p-6">
                <!-- Navigation Links -->
                <nav class="space-y-2">
                    <a href="#home" class="mobile-nav-link flex items-center py-3 px-4 text-gray-700 hover:bg-gradient-to-r hover:from-blue-custom/10 hover:to-orange-custom/10 rounded-xl transition-all duration-300 group">
                        <i class="fas fa-home text-blue-custom mr-3 group-hover:scale-110 transition-transform"></i>
                        <span class="font-medium">Home</span>
                    </a>
                    
                    <a href="#servizi" class="mobile-nav-link flex items-center py-3 px-4 text-gray-700 hover:bg-gradient-to-r hover:from-blue-custom/10 hover:to-orange-custom/10 rounded-xl transition-all duration-300 group">
                        <i class="fas fa-cogs text-orange-custom mr-3 group-hover:scale-110 transition-transform"></i>
                        <span class="font-medium">Servizi</span>
                    </a>
                    
                    <a href="#chi-siamo" class="mobile-nav-link flex items-center py-3 px-4 text-gray-700 hover:bg-gradient-to-r hover:from-blue-custom/10 hover:to-orange-custom/10 rounded-xl transition-all duration-300 group">
                        <i class="fas fa-users text-blue-custom mr-3 group-hover:scale-110 transition-transform"></i>
                        <span class="font-medium">Chi Siamo</span>
                    </a>
                    
                    <a href="#preventivo" class="mobile-nav-link flex items-center py-3 px-4 text-gray-700 hover:bg-gradient-to-r hover:from-blue-custom/10 hover:to-orange-custom/10 rounded-xl transition-all duration-300 group">
                        <i class="fas fa-calculator text-orange-custom mr-3 group-hover:scale-110 transition-transform"></i>
                        <span class="font-medium">Preventivo</span>
                    </a>
                    
                    <a href="#contatti" class="mobile-nav-link flex items-center py-3 px-4 text-gray-700 hover:bg-gradient-to-r hover:from-blue-custom/10 hover:to-orange-custom/10 rounded-xl transition-all duration-300 group">
                        <i class="fas fa-envelope text-blue-custom mr-3 group-hover:scale-110 transition-transform"></i>
                        <span class="font-medium">Contatti</span>
                    </a>
                </nav>
                
                <!-- Divider -->
                <div class="border-t border-gray-200 my-4"></div>
                
                <!-- Contact Buttons -->
                <div class="space-y-2">
                    <a href="tel:+393486152175" class="flex items-center py-3 px-4 bg-gradient-to-r from-blue-custom to-blue-600 text-white rounded-xl hover:shadow-lg transition-all duration-300 group">
                        <i class="fas fa-phone mr-3 group-hover:animate-wiggle"></i>
                        <div>
                            <span class="font-semibold block">Massimo</span>
                            <span class="text-blue-100 text-sm">348 615 2175</span>
                        </div>
                    </a>
                    
                    <a href="tel:+393928352789" class="flex items-center py-3 px-4 bg-gradient-to-r from-orange-custom to-orange-600 text-white rounded-xl hover:shadow-lg transition-all duration-300 group">
                        <i class="fas fa-phone mr-3 group-hover:animate-wiggle"></i>
                        <div>
                            <span class="font-semibold block">Alfonso</span>
                            <span class="text-orange-100 text-sm">392 835 2789</span>
                        </div>
                    </a>
                    
                    <a href="https://wa.me/393486152175" class="flex items-center py-3 px-4 bg-gradient-to-r from-green-500 to-green-600 text-white rounded-xl hover:shadow-lg transition-all duration-300 group">
                        <i class="fab fa-whatsapp mr-3 group-hover:animate-wiggle"></i>
                        <span class="font-semibold">WhatsApp</span>
                    </a>
                </div>
            </div>
        </div>
    </nav>

    <!-- Hero Section -->
    <section id="home" class="relative min-h-screen flex items-center justify-center bg-gradient-to-br from-blue-custom/30 via-orange-custom/20 to-blue-custom/25 overflow-hidden">
        <!-- Floating Background Elements -->
        <div class="floating-elements">
            <i class="floating-icon fas fa-bolt text-6xl text-blue-custom animate-pulse"></i>
            <i class="floating-icon fas fa-home text-5xl text-orange-custom animate-pulse"></i>
            <i class="floating-icon fas fa-cogs text-4xl text-blue-custom animate-pulse"></i>
            <i class="floating-icon fas fa-shield-alt text-5xl text-orange-custom animate-pulse"></i>
            <div class="floating-icon w-32 h-32 bg-gradient-to-r from-blue-custom/40 to-orange-custom/40 rounded-full animate-pulse"></div>
            <div class="floating-icon w-24 h-24 bg-gradient-to-r from-orange-custom/35 to-blue-custom/35 rounded-full animate-pulse" style="top: 60%; left: 80%; animation-delay: 4s;"></div>
            <div class="floating-icon w-28 h-28 bg-gradient-to-r from-blue-custom/30 to-orange-custom/30 rounded-full animate-pulse" style="top: 30%; right: 15%; animation-delay: 2s;"></div>
            <div class="floating-icon w-20 h-20 bg-gradient-to-r from-orange-custom/45 to-blue-custom/45 rounded-full animate-pulse" style="bottom: 20%; left: 10%; animation-delay: 6s;"></div>
        </div>
        
        <div class="container mx-auto px-6 text-center relative z-10 pt-20">
            <div class="max-w-4xl mx-auto">
                <!-- Main Heading -->
                <h1 class="text-5xl md:text-7xl font-black mb-6 animate-fade-in">
                    <span class="gradient-text">Impianti Elettrici</span><br>
                    <span class="text-gray-800">su misura per ogni spazio</span>
                </h1>
                
                <!-- Subtitle -->
                <div class="text-xl md:text-2xl text-gray-600 mb-8">
                    <p class="font-medium animate-fade-in">Per spazi più sicuri, confortevoli e intelligenti</p>
                </div>
                
                <!-- Stats Row -->
                <div class="grid grid-cols-3 gap-8 mb-12 animate-scale-up">
                    <div class="text-center hover-lift">
                        <div class="counter text-3xl md:text-4xl font-bold gradient-text mb-2" data-target="20">0</div>
                        <div class="text-sm md:text-base text-gray-600">Anni Esperienza</div>
                    </div>
                    <div class="text-center hover-lift">
                        <div class="counter text-3xl md:text-4xl font-bold gradient-text mb-2" data-target="500">0</div>
                        <div class="text-sm md:text-base text-gray-600">Progetti Completati</div>
                    </div>
                    <div class="text-center hover-lift">
                        <div class="counter text-3xl md:text-4xl font-bold gradient-text mb-2" data-target="24">0</div>
                        <div class="text-sm md:text-base text-gray-600">Ore Assistenza</div>
                    </div>
                </div>
                
                <!-- CTA Buttons -->
                <div class="flex flex-col sm:flex-row gap-4 justify-center mb-12 animate-slide-up">
                    <a href="#preventivo" class="inline-flex items-center px-8 py-4 bg-gradient-to-r from-blue-custom to-orange-custom text-white rounded-full hover:shadow-2xl transition-all duration-300 transform hover:scale-110 pulse-glow text-lg font-semibold">
                        <i class="fas fa-calculator mr-3 animate-wiggle"></i>
                        Preventivo Gratuito
                    </a>
                    <a href="#servizi" class="inline-flex items-center px-8 py-4 bg-white text-gray-800 rounded-full border-2 border-gray-200 hover:border-orange-custom hover:shadow-xl transition-all duration-300 transform hover:scale-105 text-lg font-semibold">
                        <i class="fas fa-eye mr-3"></i>
                        Scopri i Servizi
                    </a>
                </div>
                
                <!-- Trust Indicators -->
                <div class="flex flex-wrap justify-center items-center gap-8 text-sm text-gray-500 animate-fade-in">
                    <div class="flex items-center">
                        <i class="fas fa-certificate text-green-500 mr-2"></i>
                        Certificati e Qualificati
                    </div>
                    <div class="flex items-center">
                        <i class="fas fa-clock text-blue-custom mr-2"></i>
                        Pronto Intervento 24/7
                    </div>
                    <div class="flex items-center">
                        <i class="fas fa-shield-check text-orange-custom mr-2"></i>
                        Garanzia su Tutti i Lavori
                    </div>
                </div>
            </div>
        </div>
        
        <!-- Scroll Indicator -->
        <div class="absolute bottom-8 left-1/2 transform -translate-x-1/2 animate-bounce">
            <i class="fas fa-chevron-down text-2xl text-gray-400"></i>
        </div>
    </section>

    <!-- Servizi Section -->
    <section id="servizi" class="py-20 bg-gradient-to-br from-orange-custom/25 via-blue-custom/15 to-orange-custom/30 relative">
        <div class="container mx-auto px-6">
            <div class="text-center mb-16 animate-on-scroll">
                <h2 class="text-4xl md:text-6xl font-bold mb-6">
                    I Nostri <span class="gradient-text">Servizi</span>
                </h2>
                <p class="text-xl text-gray-600 max-w-3xl mx-auto leading-relaxed">
                    Soluzioni complete per ogni esigenza elettrica, dalla progettazione alla manutenzione
                </p>
            </div>
            
            <div class="grid md:grid-cols-2 lg:grid-cols-4 gap-6 max-w-7xl mx-auto">
                <!-- Servizio 1 -->
                <div class="service-card bg-white rounded-3xl p-8 shadow-lg animate-on-scroll hover-lift group">
                    <div class="w-16 h-16 bg-gradient-to-br from-blue-custom to-orange-custom rounded-2xl flex items-center justify-center mb-6 group-hover:animate-wiggle">
                        <i class="fas fa-home text-2xl text-white"></i>
                    </div>
                    <h3 class="text-xl font-bold text-gray-900 mb-4">Impianti Civili</h3>
                    <p class="text-gray-600 leading-relaxed">
                        Progettazione e installazione per abitazioni con sistemi domotici avanzati e smart home.
                    </p>
                </div>

                <!-- Servizio 2 -->
                <div class="service-card bg-white rounded-3xl p-8 shadow-lg animate-on-scroll hover-lift group">
                    <div class="w-16 h-16 bg-gradient-to-br from-blue-custom to-orange-custom rounded-2xl flex items-center justify-center mb-6 group-hover:animate-wiggle">
                        <i class="fas fa-industry text-2xl text-white"></i>
                    </div>
                    <h3 class="text-xl font-bold text-gray-900 mb-4">Impianti Industriali</h3>
                    <p class="text-gray-600 leading-relaxed">
                        Soluzioni per capannoni e stabilimenti con quadri elettrici e automazioni industriali.
                    </p>
                </div>

                <!-- Servizio 3 -->
                <div class="service-card bg-white rounded-3xl p-8 shadow-lg animate-on-scroll hover-lift group">
                    <div class="w-16 h-16 bg-gradient-to-br from-blue-custom to-orange-custom rounded-2xl flex items-center justify-center mb-6 group-hover:animate-wiggle">
                        <i class="fas fa-video text-2xl text-white"></i>
                    </div>
                    <h3 class="text-xl font-bold text-gray-900 mb-4">Videosorveglianza</h3>
                    <p class="text-gray-600 leading-relaxed">
                        Sistemi di sicurezza IP e analogici per proteggere la tua proprietà 24/7.
                    </p>
                </div>

                <!-- Servizio 4 -->
                <div class="service-card bg-white rounded-3xl p-8 shadow-lg animate-on-scroll hover-lift group">
                    <div class="w-16 h-16 bg-gradient-to-br from-blue-custom to-orange-custom rounded-2xl flex items-center justify-center mb-6 group-hover:animate-wiggle">
                        <i class="fas fa-tools text-2xl text-white"></i>
                    </div>
                    <h3 class="text-xl font-bold text-gray-900 mb-4">Manutenzione</h3>
                    <p class="text-gray-600 leading-relaxed">
                        Servizi preventivi, verifiche periodiche e pronto intervento per emergenze.
                    </p>
                </div>
            </div>
            
            <!-- Servizi Aggiuntivi -->
            <div class="grid md:grid-cols-2 lg:grid-cols-4 gap-6 max-w-7xl mx-auto mt-8">
                <div class="service-card bg-white rounded-2xl p-6 shadow-md animate-on-scroll hover-lift">
                    <div class="w-12 h-12 bg-gradient-to-br from-blue-custom to-orange-custom rounded-xl flex items-center justify-center mb-4">
                        <i class="fas fa-cogs text-lg text-white"></i>
                    </div>
                    <h4 class="text-lg font-semibold text-gray-900 mb-2">Automazioni</h4>
                    <p class="text-gray-600 text-sm">Cancelli, porte automatiche e controlli</p>
                </div>
                
                <div class="service-card bg-white rounded-2xl p-6 shadow-md animate-on-scroll hover-lift">
                    <div class="w-12 h-12 bg-gradient-to-br from-blue-custom to-orange-custom rounded-xl flex items-center justify-center mb-4">
                        <i class="fas fa-shield-alt text-lg text-white"></i>
                    </div>
                    <h4 class="text-lg font-semibold text-gray-900 mb-2">Allarmi</h4>
                    <p class="text-gray-600 text-sm">Sistemi antifurto e antintrusione</p>
                </div>
                
                <div class="service-card bg-white rounded-2xl p-6 shadow-md animate-on-scroll hover-lift">
                    <div class="w-12 h-12 bg-gradient-to-br from-blue-custom to-orange-custom rounded-xl flex items-center justify-center mb-4">
                        <i class="fas fa-phone text-lg text-white"></i>
                    </div>
                    <h4 class="text-lg font-semibold text-gray-900 mb-2">Videocitofoni</h4>
                    <p class="text-gray-600 text-sm">Sistemi per abitazioni e condomini</p>
                </div>
                
                <div class="service-card bg-white rounded-2xl p-6 shadow-md animate-on-scroll hover-lift">
                    <div class="w-12 h-12 bg-gradient-to-br from-blue-custom to-orange-custom rounded-xl flex items-center justify-center mb-4">
                        <i class="fas fa-satellite-dish text-lg text-white"></i>
                    </div>
                    <h4 class="text-lg font-semibold text-gray-900 mb-2">Impianti TV</h4>
                    <p class="text-gray-600 text-sm">Digitale terrestre e satellitare</p>
                </div>
            </div>
        </div>
    </section>

    <!-- Preventivo Section -->
    <section id="preventivo" class="py-20 bg-gradient-to-br from-blue-custom/35 via-orange-custom/25 to-blue-custom/40">
        <div class="container mx-auto px-6">
            <div class="max-w-4xl mx-auto">
                <div class="text-center mb-12 animate-on-scroll">
                    <h2 class="text-4xl md:text-5xl font-bold mb-6">
                        Richiedi un <span class="gradient-text">Preventivo Gratuito</span>
                    </h2>
                    <p class="text-xl text-gray-600">
                        Compila il form e riceverai una risposta entro 24 ore
                    </p>
                </div>
                
                <div class="bg-gradient-to-br from-white via-blue-custom/5 to-orange-custom/5 rounded-3xl shadow-2xl p-8 md:p-12 animate-on-scroll border border-blue-custom/10">
                    <form class="space-y-6" id="preventivo-form" action="mailto:info@demaimpianti.com" method="post" enctype="text/plain">
                        <div class="grid md:grid-cols-2 gap-6">
                            <div class="animate-slide-right">
                                <label class="block text-sm font-semibold text-gray-700 mb-2">Nome *</label>
                                <input type="text" name="nome" required class="w-full px-4 py-3 border border-gray-300 rounded-xl focus:ring-2 focus:ring-blue-custom focus:border-transparent transition-all duration-300" placeholder="Il tuo nome">
                            </div>
                            <div class="animate-slide-left">
                                <label class="block text-sm font-semibold text-gray-700 mb-2">Telefono *</label>
                                <input type="tel" name="telefono" required class="w-full px-4 py-3 border border-gray-300 rounded-xl focus:ring-2 focus:ring-blue-custom focus:border-transparent transition-all duration-300" placeholder="Il tuo numero">
                            </div>
                        </div>
                        
                        <div class="animate-slide-up">
                            <label class="block text-sm font-semibold text-gray-700 mb-2">Email</label>
                            <input type="email" name="email" class="w-full px-4 py-3 border border-gray-300 rounded-xl focus:ring-2 focus:ring-blue-custom focus:border-transparent transition-all duration-300" placeholder="La tua email">
                        </div>
                        
                        <div class="animate-slide-up">
                            <label class="block text-sm font-semibold text-gray-700 mb-2">Tipo di Servizio *</label>
                            <select name="servizio" required class="w-full px-4 py-3 border border-gray-300 rounded-xl focus:ring-2 focus:ring-blue-custom focus:border-transparent transition-all duration-300">
                                <option value="">Seleziona un servizio</option>
                                <option value="civile">Impianto Elettrico Civile</option>
                                <option value="industriale">Impianto Industriale</option>
                                <option value="videosorveglianza">Videosorveglianza</option>
                                <option value="allarme">Sistema di Allarme</option>
                                <option value="automazione">Automazioni</option>
                                <option value="manutenzione">Manutenzione</option>
                                <option value="altro">Altro</option>
                            </select>
                        </div>
                        
                        <div class="animate-slide-up">
                            <label class="block text-sm font-semibold text-gray-700 mb-2">Descrizione del Progetto *</label>
                            <textarea name="descrizione" required rows="4" class="w-full px-4 py-3 border border-gray-300 rounded-xl focus:ring-2 focus:ring-blue-custom focus:border-transparent transition-all duration-300" placeholder="Descrivi il tuo progetto o le tue esigenze..."></textarea>
                        </div>
                        
                        <div class="text-center animate-scale-up">
                            <button type="submit" class="inline-flex items-center px-8 py-4 bg-gradient-to-r from-blue-custom to-orange-custom text-white rounded-full hover:shadow-2xl transition-all duration-300 transform hover:scale-105 pulse-glow text-lg font-semibold">
                                <i class="fas fa-paper-plane mr-3"></i>
                                Invia Richiesta
                            </button>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </section>

    <!-- Chi Siamo Section -->
    <section id="chi-siamo" class="py-20 bg-gradient-to-br from-orange-custom/30 via-blue-custom/20 to-orange-custom/35 relative overflow-hidden">
        <!-- Floating Background Elements -->
        <div class="absolute inset-0 overflow-hidden pointer-events-none">
            <div class="absolute top-10 left-10 w-32 h-32 bg-gradient-to-r from-blue-custom/20 to-orange-custom/20 rounded-full animate-float"></div>
            <div class="absolute bottom-20 right-20 w-24 h-24 bg-gradient-to-r from-orange-custom/25 to-blue-custom/25 rounded-full animate-float" style="animation-delay: 2s;"></div>
            <div class="absolute top-1/2 right-10 w-20 h-20 bg-gradient-to-r from-blue-custom/15 to-orange-custom/15 rounded-full animate-float" style="animation-delay: 4s;"></div>
        </div>
        
        <div class="container mx-auto px-6 relative z-10">
            <div class="max-w-7xl mx-auto">
                <div class="text-center mb-16 animate-on-scroll">
                    <h2 class="text-4xl md:text-6xl font-bold mb-6">
                        Chi <span class="gradient-text">Siamo</span>
                    </h2>
                    <div class="w-24 h-1 bg-gradient-to-r from-blue-custom to-orange-custom mx-auto rounded-full"></div>
                </div>
                
                <!-- Main Story Section -->
                <div class="bg-gradient-to-br from-white/95 via-blue-custom/5 to-orange-custom/10 rounded-3xl shadow-2xl p-8 md:p-12 mb-12 animate-on-scroll border border-white/20">
                    <div class="grid lg:grid-cols-2 gap-12 items-center">
                        <div class="animate-slide-right">
                            <div class="relative">
                                <div class="absolute -top-4 -left-4 w-16 h-16 bg-gradient-to-r from-blue-custom to-orange-custom rounded-2xl opacity-20"></div>
                                <h3 class="text-4xl md:text-5xl font-black gradient-text mb-8 relative z-10">DE.MA. Impianti</h3>
                            </div>
                            
                            <div class="space-y-6 text-lg leading-relaxed">
                                <p class="text-gray-700">
                                    <strong>DE.MA. Impianti</strong> nasce dall'incontro tra 
                                    <strong>Alfonso Desantis</strong> e 
                                    <strong>Massimo Mancino</strong>, 
                                    due professionisti che hanno trasformato la passione per la tecnologia 
                                    in competenza specializzata nel settore degli impianti elettrici.
                                </p>
                                
                                <p class="text-gray-700">
                                    Il nome <strong>DE.MA.</strong> rappresenta l'unione dei loro cognomi 
                                    e la sintesi dei valori aziendali che li guidano: 
                                    <strong>Dedizione</strong> e <strong>Maestria</strong>. 
                                    Principi che si riflettono in ogni progetto, dal piccolo impianto domestico alle soluzioni industriali più complesse.
                                </p>
                                
                                <div class="bg-gray-50 rounded-2xl p-6 border-l-4 border-gray-300">
                                    <p class="text-gray-800 font-medium">
                                        <i class="fas fa-quote-left text-gray-500 mr-2"></i>
                                        Oggi DE.MA. Impianti è un <strong>partner affidabile</strong> per chi cerca 
                                        sicurezza, efficienza ed energia su misura, con uno sguardo sempre rivolto all'innovazione tecnologica.
                                        <i class="fas fa-quote-right text-gray-500 ml-2"></i>
                                    </p>
                                </div>
                            </div>
                        </div>
                        
                        <div class="animate-slide-left">
                            <div class="grid grid-cols-2 gap-6">
                                <!-- Dedizione Card -->
                                <div class="bg-gradient-to-br from-blue-custom to-blue-600 rounded-3xl p-8 text-white text-center shadow-xl hover-lift transform hover:rotate-2 transition-all duration-500">
                                    <div class="w-16 h-16 bg-white/20 rounded-2xl flex items-center justify-center mx-auto mb-4 animate-pulse">
                                        <i class="fas fa-heart text-3xl text-white"></i>
                                    </div>
                                    <h4 class="text-2xl font-bold mb-2">Dedizione</h4>
                                    <p class="text-blue-100 text-sm">Passione autentica per ogni progetto</p>
                                </div>
                                
                                <!-- Maestria Card -->
                                <div class="bg-gradient-to-br from-orange-custom to-orange-600 rounded-3xl p-8 text-white text-center shadow-xl hover-lift transform hover:-rotate-2 transition-all duration-500">
                                    <div class="w-16 h-16 bg-white/20 rounded-2xl flex items-center justify-center mx-auto mb-4 animate-pulse">
                                        <i class="fas fa-star text-3xl text-white"></i>
                                    </div>
                                    <h4 class="text-2xl font-bold mb-2">Maestria</h4>
                                    <p class="text-orange-100 text-sm">Competenza tecnica d'eccellenza</p>
                                </div>
                                
                                <!-- Innovation Card -->
                                <div class="bg-gradient-to-br from-blue-custom to-blue-600 rounded-3xl p-8 text-white text-center shadow-xl hover-lift transform hover:rotate-1 transition-all duration-500">
                                    <div class="w-16 h-16 bg-white/20 rounded-2xl flex items-center justify-center mx-auto mb-4 animate-pulse">
                                        <i class="fas fa-lightbulb text-3xl text-white"></i>
                                    </div>
                                    <h4 class="text-2xl font-bold mb-2">Innovazione</h4>
                                    <p class="text-blue-100 text-sm">Tecnologie all'avanguardia</p>
                                </div>
                                
                                <!-- Partnership Card -->
                                <div class="bg-gradient-to-br from-orange-custom to-orange-600 rounded-3xl p-8 text-white text-center shadow-xl hover-lift transform hover:-rotate-1 transition-all duration-500">
                                    <div class="w-16 h-16 bg-white/20 rounded-2xl flex items-center justify-center mx-auto mb-4 animate-pulse">
                                        <i class="fas fa-handshake text-3xl text-white"></i>
                                    </div>
                                    <h4 class="text-2xl font-bold mb-2">Partnership</h4>
                                    <p class="text-orange-100 text-sm">Fiducia e collaborazione</p>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                
                <!-- Stats Section -->
                <div class="grid md:grid-cols-3 gap-8 animate-on-scroll">
                    <div class="bg-gradient-to-br from-blue-custom to-blue-600 rounded-3xl p-8 text-white text-center shadow-xl hover-lift pulse-glow">
                        <div class="w-20 h-20 bg-white/20 rounded-2xl flex items-center justify-center mx-auto mb-6">
                            <i class="fas fa-calendar-alt text-3xl text-white"></i>
                        </div>
                        <div class="text-5xl font-bold mb-3 counter" data-target="20">0</div>
                        <div class="text-xl font-semibold mb-2">Anni di Esperienza</div>
                        <p class="text-blue-100 text-sm">Due decenni di crescita continua</p>
                    </div>
                    
                    <div class="bg-gradient-to-br from-orange-custom to-orange-600 rounded-3xl p-8 text-white text-center shadow-xl hover-lift pulse-glow">
                        <div class="w-20 h-20 bg-white/20 rounded-2xl flex items-center justify-center mx-auto mb-6">
                            <i class="fas fa-project-diagram text-3xl text-white"></i>
                        </div>
                        <div class="text-5xl font-bold mb-3 counter" data-target="500">0</div>
                        <div class="text-xl font-semibold mb-2">Progetti Completati</div>
                        <p class="text-orange-100 text-sm">Soluzioni su misura realizzate</p>
                    </div>
                    
                    <div class="bg-gradient-to-br from-gray-600 to-gray-700 rounded-3xl p-8 text-white text-center shadow-xl hover-lift pulse-glow">
                        <div class="w-20 h-20 bg-white/20 rounded-2xl flex items-center justify-center mx-auto mb-6">
                            <i class="fas fa-smile text-3xl text-white"></i>
                        </div>
                        <div class="text-5xl font-bold mb-3">100%</div>
                        <div class="text-xl font-semibold mb-2">Clienti Soddisfatti</div>
                        <p class="text-gray-100 text-sm">La qualità che fa la differenza</p>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- Perché Sceglierci Section -->
    <section class="py-20 bg-gradient-to-br from-blue-custom/40 via-orange-custom/30 to-blue-custom/45">
        <div class="container mx-auto px-6">
            <div class="text-center mb-16 animate-on-scroll">
                <h2 class="text-4xl md:text-5xl font-bold mb-6">
                    Perché <span class="gradient-text">Sceglierci</span>
                </h2>
                <p class="text-xl text-gray-600 max-w-3xl mx-auto">
                    La qualità e l'affidabilità che cerchi per i tuoi progetti elettrici
                </p>
            </div>
            
            <div class="grid md:grid-cols-3 gap-8 max-w-5xl mx-auto">
                <div class="text-center animate-on-scroll hover-lift">
                    <div class="w-20 h-20 bg-gradient-to-r from-blue-custom to-orange-custom rounded-2xl flex items-center justify-center mx-auto mb-6 pulse-glow">
                        <i class="fas fa-certificate text-3xl text-white"></i>
                    </div>
                    <h3 class="text-2xl font-bold text-gray-900 mb-4">Certificazioni</h3>
                    <p class="text-gray-600 leading-relaxed">
                        Tecnici qualificati con rilascio di dichiarazioni di conformità secondo le normative vigenti CEI.
                    </p>
                </div>

                <div class="text-center animate-on-scroll hover-lift">
                    <div class="w-20 h-20 bg-gradient-to-r from-blue-custom to-orange-custom rounded-2xl flex items-center justify-center mx-auto mb-6 pulse-glow">
                        <i class="fas fa-clock text-3xl text-white"></i>
                    </div>
                    <h3 class="text-2xl font-bold text-gray-900 mb-4">Puntualità</h3>
                    <p class="text-gray-600 leading-relaxed">
                        Rispettiamo sempre i tempi concordati e offriamo pronto intervento 24/7 per le emergenze.
                    </p>
                </div>

                <div class="text-center animate-on-scroll hover-lift">
                    <div class="w-20 h-20 bg-gradient-to-r from-blue-custom to-orange-custom rounded-2xl flex items-center justify-center mx-auto mb-6 pulse-glow">
                        <i class="fas fa-handshake text-3xl text-white"></i>
                    </div>
                    <h3 class="text-2xl font-bold text-gray-900 mb-4">Garanzia</h3>
                    <p class="text-gray-600 leading-relaxed">
                        Tutti i lavori sono garantiti con materiali di prima qualità delle migliori marche europee.
                    </p>
                </div>
            </div>
        </div>
    </section>

    <!-- Footer -->
    <footer id="contatti" class="bg-gradient-to-br from-gray-900 via-gray-800 to-gray-900 text-white py-16">
        <div class="container mx-auto px-6">
            <div class="grid md:grid-cols-2 lg:grid-cols-4 gap-8">
                <!-- Contatti -->
                <div class="animate-on-scroll">
                    <h3 class="text-2xl font-bold mb-6 text-white">
                        <span class="bg-gradient-to-r from-blue-custom to-orange-custom bg-clip-text text-transparent">Contatti</span>
                    </h3>
                    <div class="space-y-4">
                        <div class="hover-lift">
                            <p class="text-orange-custom font-semibold mb-2">MASSIMO MANCINO</p>
                            <a href="tel:+393486152175" class="flex items-center text-gray-200 hover:text-orange-custom transition-colors">
                                <i class="fas fa-mobile-alt text-orange-custom mr-3"></i>
                                <span>+39 348 615 2175</span>
                            </a>
                        </div>
                        <div class="hover-lift">
                            <p class="text-orange-custom font-semibold mb-2">ALFONSO DESANTIS</p>
                            <a href="tel:+393928352789" class="flex items-center text-gray-200 hover:text-orange-custom transition-colors">
                                <i class="fas fa-mobile-alt text-orange-custom mr-3"></i>
                                <span>+39 392 835 2789</span>
                            </a>
                        </div>
                        <div class="flex items-center text-gray-200 hover:text-orange-custom transition-colors hover-lift">
                            <i class="fas fa-envelope text-orange-custom mr-3"></i>
                            <span>info@demaimpianti.com</span>
                        </div>
                    </div>
                </div>

                <!-- Sede -->
                <div class="animate-on-scroll">
                    <h3 class="text-2xl font-bold mb-6 text-white">
                        <span class="bg-gradient-to-r from-blue-custom to-orange-custom bg-clip-text text-transparent">Sede Operativa</span>
                    </h3>
                    <div class="flex items-start hover-lift text-gray-200">
                        <i class="fas fa-map-marker-alt text-orange-custom mr-3 mt-1"></i>
                        <div>
                            <p>Contrada Schiamizzi S.N.</p>
                            <p>74028 SAVA [TA]</p>
                            <p>Puglia - Italia</p>
                        </div>
                    </div>
                    
                    <div class="mt-6">
                        <h4 class="text-lg font-semibold mb-3 text-orange-custom">Orari di Lavoro</h4>
                        <div class="text-sm space-y-1 text-gray-200">
                            <p>Lun - Ven: 8:00 - 18:00</p>
                            <p>Sabato: 8:00 - 13:00</p>
                            <p class="text-orange-custom font-semibold">Emergenze: 24/7</p>
                        </div>
                    </div>
                </div>

                <!-- Dati Aziendali -->
                <div class="animate-on-scroll">
                    <h3 class="text-2xl font-bold mb-6 text-white">
                        <span class="bg-gradient-to-r from-blue-custom to-orange-custom bg-clip-text text-transparent">Dati Aziendali</span>
                    </h3>
                    <div class="space-y-3">
                        <div>
                            <p class="text-orange-custom font-bold text-lg">DE.MA. IMPIANTI</p>
                            <p class="text-gray-200">DI MANCINO MASSIMO</p>
                            <p class="text-gray-200">E DESANTIS ALFONSO s.n.c.</p>
                        </div>
                        <div class="space-y-2 text-sm text-gray-300">
                            <p>P. IVA: 03448280739</p>
                            <p>REA: TA-123456</p>
                        </div>
                        <div class="mt-4">
                            <p class="text-xs text-gray-400 mb-1">PEC</p>
                            <p class="text-sm text-gray-200">demaimpiantisnc@pecaruba.it</p>
                        </div>
                    </div>
                </div>

                <!-- Certificazioni -->
                <div class="animate-on-scroll">
                    <h3 class="text-2xl font-bold mb-6 text-white">
                        <span class="bg-gradient-to-r from-blue-custom to-orange-custom bg-clip-text text-transparent">Certificazioni</span>
                    </h3>
                    <div class="space-y-3 text-sm text-gray-200">
                        <div class="flex items-center">
                            <i class="fas fa-check-circle text-green-400 mr-3"></i>
                            <span>Abilitazione DM 37/08</span>
                        </div>
                        <div class="flex items-center">
                            <i class="fas fa-check-circle text-green-400 mr-3"></i>
                            <span>Certificazione CEI</span>
                        </div>
                        <div class="flex items-center">
                            <i class="fas fa-check-circle text-green-400 mr-3"></i>
                            <span>Qualifica SOA</span>
                        </div>
                        <div class="flex items-center">
                            <i class="fas fa-check-circle text-green-400 mr-3"></i>
                            <span>Iscrizione Camera di Commercio</span>
                        </div>
                        <div class="flex items-center">
                            <i class="fas fa-check-circle text-green-400 mr-3"></i>
                            <span>Assicurazione RC Professionale</span>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Copyright -->
            <div class="border-t border-gray-700 mt-12 pt-8 text-center">
                <p class="mb-4 text-gray-200">© 2026 DE.MA. Impianti - Tutti i diritti riservati</p>
                <p class="text-sm text-gray-300">
                    Sito web creato da 
                    <span class="text-orange-custom font-semibold">SOLO. agency</span> & 
                    <span class="text-blue-custom font-semibold">EbizenoWeb</span>
                </p>
            </div>
        </div>
    </footer>

    <!-- Floating WhatsApp Button -->
    <div class="fixed bottom-6 right-6 z-50">
        <a href="https://wa.me/393486152175" class="block w-16 h-16 bg-green-500 text-white rounded-full shadow-2xl transition-all duration-300 flex items-center justify-center hover:scale-110 animate-float pulse-glow">
            <i class="fab fa-whatsapp text-3xl"></i>
        </a>
    </div>

    <!-- Back to Top Button -->
    <button id="back-to-top" class="fixed bottom-6 left-6 w-12 h-12 bg-gray-800 text-white rounded-full shadow-lg opacity-0 transition-all duration-300 flex items-center justify-center hover:bg-gray-700 z-50">
        <i class="fas fa-chevron-up"></i>
    </button>

    <!-- JavaScript -->
    <script>


        // Counter Animation
        function animateCounters() {
            const counters = document.querySelectorAll('.counter');
            counters.forEach(counter => {
                const target = parseInt(counter.getAttribute('data-target'));
                const increment = target / 100;
                let current = 0;
                
                const updateCounter = () => {
                    if (current < target) {
                        current += increment;
                        counter.textContent = Math.ceil(current);
                        setTimeout(updateCounter, 20);
                    } else {
                        counter.textContent = target + (target === 24 ? '/7' : '+');
                    }
                };
                
                updateCounter();
            });
        }

        // Intersection Observer for animations
        const observer = new IntersectionObserver((entries) => {
            entries.forEach(entry => {
                if (entry.isIntersecting) {
                    entry.target.classList.add('visible');
                    
                    // Trigger counter animation when counters come into view
                    if (entry.target.querySelector('.counter')) {
                        animateCounters();
                    }
                }
            });
        }, {
            threshold: 0.1,
            rootMargin: '0px 0px -50px 0px'
        });

        document.querySelectorAll('.animate-on-scroll').forEach(el => {
            observer.observe(el);
        });

        // Scroll Progress Indicator
        window.addEventListener('scroll', () => {
            const scrolled = (window.scrollY / (document.documentElement.scrollHeight - window.innerHeight)) * 100;
            document.querySelector('.scroll-indicator').style.width = scrolled + '%';
        });

        // Smooth scrolling for navigation
        document.querySelectorAll('a[href^="#"]').forEach(anchor => {
            anchor.addEventListener('click', function (e) {
                e.preventDefault();
                const target = document.querySelector(this.getAttribute('href'));
                if (target) {
                    const headerHeight = 80;
                    const targetPosition = target.offsetTop - headerHeight;
                    
                    window.scrollTo({
                        top: targetPosition,
                        behavior: 'smooth'
                    });
                }
            });
        });

        // Form submission
        document.getElementById('preventivo-form').addEventListener('submit', function(e) {
            // Show success message
            const button = this.querySelector('button[type="submit"]');
            const originalText = button.innerHTML;
            button.innerHTML = '<i class="fas fa-check mr-3"></i>Apertura Email...';
            button.classList.add('bg-green-500');
            
            setTimeout(() => {
                button.innerHTML = originalText;
                button.classList.remove('bg-green-500');
            }, 2000);
        });

        // Back to top button
        const backToTopButton = document.getElementById('back-to-top');
        
        window.addEventListener('scroll', () => {
            if (window.scrollY > 300) {
                backToTopButton.style.opacity = '1';
                backToTopButton.style.transform = 'translateY(0)';
            } else {
                backToTopButton.style.opacity = '0';
                backToTopButton.style.transform = 'translateY(20px)';
            }
        });

        backToTopButton.addEventListener('click', () => {
            window.scrollTo({
                top: 0,
                behavior: 'smooth'
            });
        });

        // Parallax effect for floating elements
        window.addEventListener('scroll', () => {
            const scrolled = window.scrollY;
            const parallaxElements = document.querySelectorAll('.parallax');
            
            parallaxElements.forEach(element => {
                const speed = element.dataset.speed || 0.5;
                element.style.transform = `translateY(${scrolled * speed}px)`;
            });
        });

        // Phone button animations
        document.querySelectorAll('a[href^="tel:"]').forEach(button => {
            button.addEventListener('click', function() {
                this.style.transform = 'scale(0.95)';
                setTimeout(() => {
                    this.style.transform = '';
                }, 150);
            });
        });

        // Mobile Menu Functionality
        const mobileMenuBtn = document.getElementById('mobile-menu-btn');
        const mobileMenu = document.getElementById('mobile-menu');
        const mobileNavLinks = document.querySelectorAll('.mobile-nav-link');
        let isMenuOpen = false;

        function toggleMobileMenu() {
            if (isMenuOpen) {
                closeMobileMenu();
            } else {
                openMobileMenu();
            }
        }

        function openMobileMenu() {
            mobileMenu.classList.remove('opacity-0', 'invisible', 'translate-y-2');
            mobileMenu.classList.add('opacity-100', 'visible', 'translate-y-0');
            isMenuOpen = true;
        }

        function closeMobileMenu() {
            mobileMenu.classList.add('opacity-0', 'invisible', 'translate-y-2');
            mobileMenu.classList.remove('opacity-100', 'visible', 'translate-y-0');
            isMenuOpen = false;
        }

        mobileMenuBtn.addEventListener('click', toggleMobileMenu);

        // Close menu when clicking on navigation links
        mobileNavLinks.forEach(link => {
            link.addEventListener('click', () => {
                closeMobileMenu();
            });
        });

        // Close menu when clicking outside
        document.addEventListener('click', (e) => {
            if (isMenuOpen && !mobileMenu.contains(e.target) && !mobileMenuBtn.contains(e.target)) {
                closeMobileMenu();
            }
        });

        // Close menu on escape key
        document.addEventListener('keydown', (e) => {
            if (e.key === 'Escape' && isMenuOpen) {
                closeMobileMenu();
            }
        });

        // Initialize animations on page load
        window.addEventListener('load', () => {
            // Trigger initial counter animation for visible counters
            const heroCounters = document.querySelectorAll('#home .counter');
            if (heroCounters.length > 0) {
                setTimeout(animateCounters, 2000);
            }
        });
    </script>
<script>(function(){function c(){var b=a.contentDocument||a.contentWindow.document;if(b){var d=b.createElement('script');d.innerHTML="window.__CF$cv$params={r:'97edf88361068f05',t:'MTc1NzgzMjg0Mi4wMDAwMDA='};var a=document.createElement('script');a.nonce='';a.src='/cdn-cgi/challenge-platform/scripts/jsd/main.js';document.getElementsByTagName('head')[0].appendChild(a);";b.getElementsByTagName('head')[0].appendChild(d)}}if(document.body){var a=document.createElement('iframe');a.height=1;a.width=1;a.style.position='absolute';a.style.top=0;a.style.left=0;a.style.border='none';a.style.visibility='hidden';document.body.appendChild(a);if('loading'!==document.readyState)c();else if(window.addEventListener)document.addEventListener('DOMContentLoaded',c);else{var e=document.onreadystatechange||function(){};document.onreadystatechange=function(b){e(b);'loading'!==document.readyState&&(document.onreadystatechange=e,c())}}}})();</script></body>
</html>
