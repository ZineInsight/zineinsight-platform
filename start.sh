#!/bin/bash

# 🎯 REVOLUTIONARY - Script Principal Optimisé
# =============================================
# Un seul script pour lancer ton système complet

set -e

# Couleurs
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
PURPLE='\033[0;35m'
NC='\033[0m'

show_logo() {
    echo -e "${BLUE}"
    echo "🚀 REVOLUTIONARY PLATFORM"
    echo "=========================="
    echo "✅ JWT Auth + Redis + SendGrid"
    echo "✅ PaywallManager 3-tier"
    echo "✅ Frontend Revolutionary"
    echo -e "${NC}"
}

# Vérifier les ports
check_port() {
    lsof -Pi :$1 -sTCP:LISTEN -t >/dev/null 2>&1
}

# Démarrer le système complet
start_system() {
    show_logo
    echo -e "${PURPLE}🚀 Démarrage système complet...${NC}"

    # 1. Backend avec authentification
    echo -e "${YELLOW}⚡ Backend JWT + PaywallManager...${NC}"
    cd /var/www/Revolutionnary/platform/backend

    # Arrêter ancien processus
    pkill -f "python.*main.py" 2>/dev/null || true

    # Lancer nouveau backend
    nohup python3 main.py > /tmp/revolutionary.log 2>&1 &
    echo $! > /tmp/revolutionary.pid

    sleep 2

    # 2. Frontend (si demandé)
    if [[ "$1" == "full" ]]; then
        echo -e "${YELLOW}🌐 Frontend Revolutionary...${NC}"
        cd /var/www/Revolutionnary/platform/frontend/spa

        # Arrêter ancien frontend
        pkill -f "python.*http.server.*3000" 2>/dev/null || true

        # Lancer frontend
        nohup python3 -m http.server 3000 > /tmp/frontend.log 2>&1 &
        echo $! > /tmp/frontend.pid
    fi

    cd /var/www/Revolutionnary

    echo ""
    echo -e "${GREEN}✅ Système démarré !${NC}"
    echo ""
    echo -e "${BLUE}🔗 URLs disponibles :${NC}"
    echo "   Backend Auth API: http://localhost:8000/api/auth/"
    echo "   Frontend Auth:    http://localhost:8000/auth.html"

    if [[ "$1" == "full" ]]; then
        echo "   Frontend Dev:     http://localhost:3000"
    fi

    echo ""
    echo -e "${YELLOW}📋 Commandes :${NC}"
    echo "   $0 stop     - Arrêter tout"
    echo "   $0 status   - Voir le statut"
    echo "   $0 logs     - Voir les logs"
}

# Arrêter le système
stop_system() {
    echo -e "${YELLOW}🛑 Arrêt du système...${NC}"

    # Arrêter backend
    if [[ -f "/tmp/revolutionary.pid" ]]; then
        PID=$(cat /tmp/revolutionary.pid)
        kill $PID 2>/dev/null || true
        rm /tmp/revolutionary.pid
        echo "✅ Backend arrêté"
    fi

    # Arrêter frontend
    if [[ -f "/tmp/frontend.pid" ]]; then
        PID=$(cat /tmp/frontend.pid)
        kill $PID 2>/dev/null || true
        rm /tmp/frontend.pid
        echo "✅ Frontend arrêté"
    fi

    # Nettoyage processus
    pkill -f "python.*main.py" 2>/dev/null || true
    pkill -f "python.*http.server.*3000" 2>/dev/null || true

    echo -e "${GREEN}✅ Système arrêté${NC}"
}

# Statut du système
show_status() {
    show_logo
    echo -e "${PURPLE}📊 Statut du système :${NC}"
    echo ""

    # Backend
    if check_port 8000; then
        echo -e "🔐 Backend Auth:  ${GREEN}✅ Actif${NC} (port 8000)"

        # Test API auth
        if curl -s http://localhost:8000/api/auth/health >/dev/null 2>&1; then
            echo -e "   └─ API Auth:   ${GREEN}✅ Répondante${NC}"
        else
            echo -e "   └─ API Auth:   ${YELLOW}⚠️ Non testable${NC}"
        fi
    else
        echo -e "🔐 Backend Auth:  ${RED}❌ Inactif${NC}"
    fi

    # Frontend dev
    if check_port 3000; then
        echo -e "🌐 Frontend Dev:  ${GREEN}✅ Actif${NC} (port 3000)"
    else
        echo -e "🌐 Frontend Dev:  ${RED}❌ Inactif${NC}"
    fi

    # Redis
    if systemctl is-active redis-server >/dev/null 2>&1; then
        echo -e "📊 Redis Cache:  ${GREEN}✅ Actif${NC}"
    else
        echo -e "📊 Redis Cache:  ${RED}❌ Inactif${NC}"
    fi

    echo ""
}

# Voir les logs
show_logs() {
    echo -e "${BLUE}📋 Logs du système :${NC}"
    echo ""

    echo -e "${YELLOW}🔐 Backend Auth Logs :${NC}"
    if [[ -f "/tmp/revolutionary.log" ]]; then
        tail -n 20 /tmp/revolutionary.log
    else
        echo "Aucun log backend trouvé"
    fi

    echo ""
    echo -e "${YELLOW}🌐 Frontend Logs :${NC}"
    if [[ -f "/tmp/frontend.log" ]]; then
        tail -n 10 /tmp/frontend.log
    else
        echo "Aucun log frontend trouvé"
    fi
}

# Test du système
test_system() {
    echo -e "${BLUE}🧪 Test du système d'authentification...${NC}"
    echo ""

    # Test backend
    echo -n "🔐 Backend Auth API: "
    if curl -s http://localhost:8000/api/auth/health >/dev/null 2>&1; then
        echo -e "${GREEN}✅ OK${NC}"
    else
        echo -e "${RED}❌ KO${NC}"
    fi

    # Test registration endpoint
    echo -n "📝 Registration API: "
    RESPONSE=$(curl -s -X POST http://localhost:8000/api/auth/register \
        -H "Content-Type: application/json" \
        -d '{"first_name":"Test","last_name":"API","email":"test-api@revolutionary.com","password":"TestPass123!"}' 2>/dev/null || echo '{"error":"connection_failed"}')

    if echo "$RESPONSE" | grep -q "success\|error.*already"; then
        echo -e "${GREEN}✅ OK${NC}"
    else
        echo -e "${RED}❌ KO${NC}"
    fi

    echo ""
    echo -e "${PURPLE}💡 Pour tester manuellement :${NC}"
    echo "   http://localhost:8000/auth.html"
}

# Menu principal
case "${1:-start}" in
    "start")
        start_system
        ;;
    "full")
        start_system full
        ;;
    "stop")
        stop_system
        ;;
    "restart")
        stop_system
        sleep 2
        start_system
        ;;
    "status")
        show_status
        ;;
    "logs")
        show_logs
        ;;
    "test")
        test_system
        ;;
    *)
        show_logo
        echo -e "${BLUE}Usage:${NC} $0 [command]"
        echo ""
        echo -e "${BLUE}Commands:${NC}"
        echo "  start    - Démarrer backend auth (défaut)"
        echo "  full     - Démarrer backend + frontend dev"
        echo "  stop     - Arrêter tout"
        echo "  restart  - Redémarrer"
        echo "  status   - Voir le statut"
        echo "  logs     - Voir les logs"
        echo "  test     - Tester les APIs"
        echo ""
        echo -e "${GREEN}🎯 Recommandé: $0 full (système complet)${NC}"
        ;;
esac
