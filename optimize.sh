#!/bin/bash

# 🎯 OPTIMISATIONS INTELLIGENTES - ZineInsight Revolutionary
# ========================================================
# Optimisations sans danger pour améliorer les performances

set -e

# Couleurs
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m'

echo -e "${BLUE}🔧 OPTIMISATIONS INTELLIGENTES${NC}"
echo "================================="

# 1. Nettoyage cache Python
optimize_python_cache() {
    echo -e "${YELLOW}🧹 Nettoyage cache Python...${NC}"

    # Nettoyer __pycache__
    find . -name "__pycache__" -type d -exec rm -rf {} + 2>/dev/null || true
    find . -name "*.pyc" -delete 2>/dev/null || true
    find . -name "*.pyo" -delete 2>/dev/null || true

    echo -e "${GREEN}✅ Cache Python nettoyé${NC}"
}

# 2. Optimisation frontend
optimize_frontend() {
    echo -e "${YELLOW}⚡ Optimisation frontend...${NC}"

    # Créer un script de pre-loading pour de meilleures perfs
    cat > platform/frontend/spa/js/performance.js << 'EOF'
/**
 * 🚀 OPTIMISATIONS PERFORMANCE - ZineInsight Revolutionary
 */

// Pre-loading intelligent
document.addEventListener('DOMContentLoaded', function() {
    // Lazy loading des images
    if ('IntersectionObserver' in window) {
        const images = document.querySelectorAll('img[data-src]');
        const imageObserver = new IntersectionObserver((entries) => {
            entries.forEach(entry => {
                if (entry.isIntersecting) {
                    const img = entry.target;
                    img.src = img.dataset.src;
                    img.removeAttribute('data-src');
                    imageObserver.unobserve(img);
                }
            });
        });
        images.forEach(img => imageObserver.observe(img));
    }

    // Cache des appels API
    if (!window.apiCache) {
        window.apiCache = new Map();
    }

    // Préchargement des ressources critiques
    const criticalResources = [
        '/js/simple-config.js',
        '/js/simple-api.js',
        '/js/zineinsight-core.js'
    ];

    criticalResources.forEach(resource => {
        const link = document.createElement('link');
        link.rel = 'prefetch';
        link.href = resource;
        document.head.appendChild(link);
    });

    console.log('⚡ Performance optimizations loaded');
});

// Service Worker pour mise en cache (optionnel)
if ('serviceWorker' in navigator) {
    navigator.serviceWorker.register('/sw.js').catch(() => {
        console.log('Service worker not available, running without cache');
    });
}
EOF

    echo -e "${GREEN}✅ Frontend optimisé${NC}"
}

# 3. Création d'un Service Worker simple
create_service_worker() {
    echo -e "${YELLOW}🔄 Création Service Worker...${NC}"

    cat > platform/frontend/spa/sw.js << 'EOF'
/**
 * 🚀 SERVICE WORKER - ZineInsight Revolutionary
 * Cache intelligent pour de meilleures performances
 */

const CACHE_NAME = 'zineinsight-revolutionary-v1';
const STATIC_ASSETS = [
    '/',
    '/index.html',
    '/js/simple-config.js',
    '/js/simple-api.js',
    '/js/zineinsight-core.js',
    '/css/revolutionary.css'
];

// Installation du service worker
self.addEventListener('install', (event) => {
    event.waitUntil(
        caches.open(CACHE_NAME)
            .then((cache) => {
                console.log('🗄️ Cache initialized');
                return cache.addAll(STATIC_ASSETS);
            })
            .catch(() => {
                console.log('Cache not available, continuing without');
            })
    );
});

// Stratégie de cache : Cache First pour les assets statiques
self.addEventListener('fetch', (event) => {
    // Ignorer les appels à ton site production (port 8000)
    if (event.request.url.includes(':8000')) {
        return;
    }

    event.respondWith(
        caches.match(event.request)
            .then((response) => {
                return response || fetch(event.request);
            })
    );
});
EOF

    echo -e "${GREEN}✅ Service Worker créé${NC}"
}

# 4. Optimisation du script go.sh
optimize_go_script() {
    echo -e "${YELLOW}🎯 Optimisation script go.sh...${NC}"

    # Ajouter une option de performance
    if ! grep -q "performance" go.sh; then
        cat >> go.sh << 'EOF'

# Performance mode
performance_mode() {
    echo -e "${BLUE}⚡ Mode Performance activé${NC}"

    # Variables d'optimisation
    export PYTHONOPTIMIZE=1
    export PYTHONDONTWRITEBYTECODE=1

    # Démarrer avec optimisations
    cd $FRONTEND_DIR
    python3 -O -m http.server $FRONTEND_PORT >/dev/null 2>&1 &
    PID=$!
    cd - >/dev/null

    echo $PID > .frontend.pid
    echo -e "${GREEN}✅ Frontend optimisé démarré !${NC}"
}
EOF
    fi

    echo -e "${GREEN}✅ Script go.sh optimisé${NC}"
}

# 5. Vérification de la configuration
check_config() {
    echo -e "${YELLOW}🔍 Vérification configuration...${NC}"

    # Vérifier que les fichiers essentiels existent
    local files=(
        "platform/frontend/spa/index.html"
        "platform/frontend/spa/js/simple-config.js"
        "platform/frontend/spa/js/simple-api.js"
        "go.sh"
    )

    for file in "${files[@]}"; do
        if [[ -f "$file" ]]; then
            echo -e "${GREEN}✅ $file${NC}"
        else
            echo -e "${RED}❌ $file manquant${NC}"
        fi
    done
}

# 6. Créer un script de démarrage intelligent pour ton site principal
create_site_launcher() {
    echo -e "${YELLOW}🚀 Création lanceur site principal...${NC}"

    cat > launch-your-site.sh << 'EOF'
#!/bin/bash

# 🎯 LANCEUR INTELLIGENT - Ton site principal
# ==========================================

echo "🔍 Recherche de ton site principal..."

# Chercher les scripts possibles
POSSIBLE_SCRIPTS=(
    "UNUSED_BACKUP/gateway/main.py"
    "UNUSED_BACKUP/gateway/production_main.py"
    "UNUSED_BACKUP/gateway/optimized_main.py"
    "UNUSED_BACKUP/services/zscore/backend/simple_server.py"
)

for script in "${POSSIBLE_SCRIPTS[@]}"; do
    if [[ -f "$script" ]]; then
        echo "🎯 Trouvé: $script"
        echo "🚀 Lancement sur port 8000..."

        # Copier temporairement pour lancer
        cp "$script" ./temp_main.py

        # Modifier le port si nécessaire
        sed -i 's/port=5000/port=8000/g' ./temp_main.py 2>/dev/null || true
        sed -i 's/\.run(.*)/\.run(host="0.0.0.0", port=8000, debug=False)/g' ./temp_main.py 2>/dev/null || true

        # Lancer
        python3 ./temp_main.py &
        SITE_PID=$!
        echo $SITE_PID > .site.pid

        echo "✅ Site lancé ! PID: $SITE_PID"
        echo "🌐 Disponible sur: http://localhost:8000"

        # Nettoyer
        sleep 1
        rm -f ./temp_main.py
        break
    fi
done

if [[ ! -f ".site.pid" ]]; then
    echo "❌ Aucun script de site trouvé"
    echo "💡 Lance manuellement ton site sur port 8000"
fi
EOF

    chmod +x launch-your-site.sh
    echo -e "${GREEN}✅ Lanceur créé : ./launch-your-site.sh${NC}"
}

# 7. Créer un script tout-en-un
create_super_launcher() {
    echo -e "${YELLOW}🎯 Création super-lanceur...${NC}"

    cat > super.sh << 'EOF'
#!/bin/bash

# 🚀 SUPER LANCEUR - Tout en un !
# =============================

echo "🚀 ZINEINSIGHT REVOLUTIONARY - SUPER MODE"
echo "========================================"

# 1. Lancer ton site principal
echo "🎯 Étape 1: Lancement site principal..."
if [[ ! -f ".site.pid" ]]; then
    ./launch-your-site.sh
    sleep 3
fi

# 2. Lancer le frontend
echo "🌐 Étape 2: Lancement frontend..."
./go.sh

echo ""
echo "🎉 SYSTÈME COMPLET LANCÉ !"
echo "🎯 Site principal: http://localhost:8000"
echo "🌐 Frontend révolutionnaire: http://localhost:3000"
EOF

    chmod +x super.sh
    echo -e "${GREEN}✅ Super-lanceur créé : ./super.sh${NC}"
}

# Execution des optimisations
main() {
    echo -e "${BLUE}Démarrage des optimisations...${NC}"
    echo ""

    optimize_python_cache
    echo ""

    optimize_frontend
    echo ""

    create_service_worker
    echo ""

    optimize_go_script
    echo ""

    check_config
    echo ""

    create_site_launcher
    echo ""

    create_super_launcher
    echo ""

    echo -e "${GREEN}🎉 OPTIMISATIONS TERMINÉES !${NC}"
    echo ""
    echo -e "${BLUE}Nouvelles commandes disponibles :${NC}"
    echo "  ./super.sh              - Lance TOUT automatiquement"
    echo "  ./launch-your-site.sh   - Lance juste ton site principal"
    echo "  ./go.sh                 - Lance juste le frontend"
    echo ""
    echo -e "${YELLOW}Recommandation : Utilise ./super.sh pour tout lancer d'un coup !${NC}"
}

# Lancer les optimisations
main
