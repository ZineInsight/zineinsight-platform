#!/bin/bash

# 🎯 ZINEINSIGHT REVOLUTIONARY - LE SCRIPT FINAL
# ===============================================
# Un seul script. Une seule mission : Lancer ton frontend révolutionnaire !

set -e

# Configuration ultra-simple
FRONTEND_DIR="platform/frontend/spa"
FRONTEND_PORT=3000
YOUR_SITE="http://localhost:8000"

# Couleurs
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m'

# Logo révolutionnaire
show_logo() {
    echo -e "${BLUE}"
    echo "  🚀 ZINEINSIGHT REVOLUTIONARY"
    echo "  ============================="
    echo -e "${NC}"
}

# Vérifier un port
check_port() {
    lsof -Pi :$1 -sTCP:LISTEN -t >/dev/null 2>&1
}

# Arrêter tout
stop_all() {
    echo -e "${YELLOW}🛑 Arrêt...${NC}"

    # Tuer le frontend s'il existe
    if [ -f .frontend.pid ]; then
        PID=$(cat .frontend.pid)
        kill $PID 2>/dev/null || true
        rm .frontend.pid
        echo -e "${GREEN}✅ Frontend arrêté${NC}"
    fi

    # Nettoyer les anciens processus
    pkill -f "python.*spa.*3000" 2>/dev/null || true

    echo -e "${GREEN}✅ Nettoyage terminé${NC}"
}

# Démarrer le frontend
start_frontend() {
    show_logo

    echo -e "${BLUE}🔍 Vérifications...${NC}"

    # Vérifier que ton site tourne
    if ! curl -s "$YOUR_SITE" >/dev/null; then
        echo -e "${RED}❌ Ton site ne répond pas sur port 8000${NC}"
        echo -e "${YELLOW}💡 Lance d'abord ton site principal !${NC}"
        exit 1
    fi
    echo -e "${GREEN}✅ Ton site production répond${NC}"

    # Vérifier le port 3000
    if check_port $FRONTEND_PORT; then
        echo -e "${YELLOW}⚠️ Port 3000 occupé, on libère...${NC}"
        pkill -f "python.*spa" 2>/dev/null || true
        sleep 2
    fi

    echo -e "${BLUE}🚀 Lancement frontend révolutionnaire...${NC}"

    # Démarrer le serveur HTTP simple
    cd $FRONTEND_DIR
    python3 -m http.server $FRONTEND_PORT >/dev/null 2>&1 &
    PID=$!
    cd - >/dev/null

    # Sauver le PID
    echo $PID > .frontend.pid

    # Vérifier que ça marche
    sleep 2
    if kill -0 $PID 2>/dev/null; then
        echo -e "${GREEN}✅ Frontend démarré !${NC}"
        echo ""
        echo -e "${BLUE}🌐 Frontend révolutionnaire :${NC} http://localhost:$FRONTEND_PORT"
        echo -e "${BLUE}🔗 Ton site production :${NC} $YOUR_SITE"
        echo ""
        echo -e "${GREEN}🎯 Le frontend utilise directement tes APIs !${NC}"
        echo ""
        echo -e "${YELLOW}Commandes :${NC}"
        echo "  $0 stop    - Arrêter"
        echo "  $0 test    - Ouvrir page de test"
        echo "  $0 open    - Ouvrir dans le navigateur"
    else
        echo -e "${RED}❌ Erreur démarrage${NC}"
        exit 1
    fi
}

# Test des APIs
test_apis() {
    start_frontend
    echo ""
    echo -e "${BLUE}🧪 Page de test des APIs disponible :${NC}"
    echo "  http://localhost:3000/test-api.html"
}

# Ouvrir dans le navigateur
open_browser() {
    if check_port $FRONTEND_PORT; then
        echo -e "${GREEN}🌐 Ouverture du navigateur...${NC}"
        python3 -c "import webbrowser; webbrowser.open('http://localhost:3000')" 2>/dev/null || true
    else
        echo -e "${RED}❌ Frontend pas encore démarré${NC}"
        echo "Lance d'abord: $0 start"
    fi
}

# Statut
show_status() {
    echo -e "${BLUE}📊 Statut :${NC}"

    if curl -s "$YOUR_SITE" >/dev/null; then
        echo -e "🎯 Ton site (8000): ${GREEN}✅ ONLINE${NC}"
    else
        echo -e "🎯 Ton site (8000): ${RED}❌ OFFLINE${NC}"
    fi

    if check_port $FRONTEND_PORT; then
        echo -e "🌐 Frontend (3000): ${GREEN}✅ ONLINE${NC}"
    else
        echo -e "🌐 Frontend (3000): ${RED}❌ OFFLINE${NC}"
    fi
}

# Gestion des commandes
case "${1:-start}" in
    "start"|"")
        start_frontend
        ;;
    "stop")
        stop_all
        ;;
    "test")
        test_apis
        ;;
    "open")
        open_browser
        ;;
    "status")
        show_status
        ;;
    *)
        show_logo
        echo "Usage: $0 [command]"
        echo ""
        echo "Commands:"
        echo "  start   - Lancer le frontend (défaut)"
        echo "  stop    - Arrêter tout"
        echo "  test    - Lancer + ouvrir page de test"
        echo "  open    - Ouvrir dans le navigateur"
        echo "  status  - Voir le statut"
        echo ""
        echo -e "${GREEN}🎯 Ultra-simple : Frontend révolutionnaire → Ton site production${NC}"
        ;;
esac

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
