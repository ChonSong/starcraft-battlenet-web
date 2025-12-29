#!/bin/bash
# show-status.sh - Status display script for StarCraft Battle.net

set -e

echo "=== StarCraft Battle.net Server Status ==="
echo "Timestamp: $(date)"
echo ""

# Check containers
echo "📦 Container Status:"
echo ""

if docker ps --format "table {{.Names}}\t{{.Status}}\t{{.Ports}}" | grep -E "(starcraft|CONTAINER)"; then
    echo "✅ Containers are running"
else
    echo "❌ Some containers are not running"
    docker ps -a --format "table {{.Names}}\t{{.Status}}\t{{.Ports}}" | grep starcraft
fi

echo ""

# Check service availability
echo "🌐 Service Status:"
echo ""

# Check Nginx
if curl -f -s http://localhost/health >/dev/null 2>&1; then
    echo "✅ Web Interface: http://localhost/ - ONLINE"
else
    echo "❌ Web Interface: http://localhost/ - OFFLINE"
fi

# Check VNC service
if curl -f -s -I http://localhost:6080/ >/dev/null 2>&1; then
    echo "✅ VNC Service: http://localhost:6080/ - ONLINE"
else
    echo "❌ VNC Service: http://localhost:6080/ - OFFLINE"
fi

echo ""

# Show access information
echo "🎮 Access Information:"
echo ""
echo "🌐 Web Portal: http://localhost/"
echo "🔗 Direct VNC: http://localhost:6080/vnc.html"
echo "🔐 VNC Password: battlenet123"
echo "🌍 VNC Port: 5902 (for VNC clients)"
echo ""

# Show resource usage
echo "💾 Resource Usage:"
echo ""
echo "📊 Disk Usage:"
df -h | grep -E "(/$|/dev)" | head -5

echo ""
echo "🧠 Memory Usage:"
free -h

echo ""
echo "🔥 Container Resource Usage:"
docker stats --no-stream --format "table {{.Container}}\t{{.CPUPerc}}\t{{.MemUsage}}" starcraft-vnc starcraft-nginx 2>/dev/null || echo "Container stats not available"

echo ""

# Network info
echo "🌍 Network Information:"
echo ""
echo "🌐 External Domain: starcraft.codeovertcp.com"
echo "🏠 Local Access: http://localhost/"
echo "📡 Ports in use:"
echo "  • 80: Web interface"
echo "  • 443: HTTPS (SSL ready)"
echo "  • 5902: VNC server"
echo "  • 6080: noVNC web interface"

echo ""

# SSL certificate status
echo "🔒 SSL Certificate:"
if [ -f "./nginx/ssl/starcraft.codeovertcp.com.crt" ]; then
    echo "✅ SSL certificate available"
    openssl x509 -in "./nginx/ssl/starcraft.codeovertcp.com.crt" -noout -dates 2>/dev/null | grep -E "(Not Before|Not After)" || echo "Certificate details available"
else
    echo "⚠️  SSL certificate not found"
fi

echo ""
echo "🎯 Quick Access Commands:"
echo "  📊 Show detailed status: ./show-status.sh"
echo "  📜 View logs: docker logs -f starcraft-vnc"
echo "  🔧 Restart services: docker restart starcraft-vnc starcraft-nginx"
echo "  🛑 Stop services: docker stop starcraft-vnc starcraft-nginx"

echo ""
echo "=== End Status ==="