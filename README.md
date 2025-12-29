# StarCraft Battle.net Web Gaming Platform

Complete infrastructure for serving Battle.net and StarCraft games over the web.

## 🚀 Quick Start

```bash
docker-compose up -d
```

## 🌐 Access Information

- **Web Portal:** `http://localhost:6080/vnc.html`
- **VNC Password:** `battlenet123`
- **VNC Port:** 5902 (for VNC clients)

## 📋 Services

| Service | Description | Port |
|---------|-------------|------|
| VNC Server | Battle.net gaming desktop | 6080 (web) / 5902 (direct) |
| Nginx | Web interface & SSL termination | 80 |
| Redis | Session caching | 6379 |

## 🏗️ Architecture

```
┌─────────────────┐    ┌─────────────────┐    ┌─────────────────┐
│   User Browser   │───▶│     Nginx      │───▶│     VNC         │
│                 │    │ (Reverse Proxy) │    │   Container     │
│  Gaming Portal  │    │  • SSL/HTTPS    │    │  • Ubuntu + XFCE │
│  • Web Interface│    │  • Load Balance│    │  • Battle.net   │
│  • Auto-connect │    │  • Rate Limit   │    │  • StarCraft    │
└─────────────────┘    └─────────────────┘    └─────────────────┘
```

## 🔧 Management

### Status Monitoring
```bash
./show-status.sh
```

### View Logs
```bash
docker logs -f starcraft-vnc
docker logs -f starcraft-nginx
```

### Restart Services
```bash
docker-compose restart
```

## 🔒 Security Features

- **SSL/TLS Encryption** with automatic certificate management
- **Rate Limiting** for API endpoints
- **Security Headers** (HSTS, CSP, XSS protection)
- **Container Isolation** for secure gaming environment
- **Access Control** with VNC password protection

## 📊 Performance

- **Real-time Gaming** with low-latency VNC streaming
- **Resource Optimization** with efficient container management
- **Auto-scaling** support through Docker Compose
- **Session Persistence** via Redis caching

## 🎮 Gaming Features

- **Full Desktop Access** to Ubuntu gaming environment
- **Battle.net Auto-install** with Wine compatibility
- **StarCraft Support** with optimal graphics settings
- **Browser-based Access** from any device
- **Multi-user Support** with isolated sessions

## 🛠️ Configuration

### Environment Variables
```yaml
environment:
  - VNC_PASSWORD=battlenet123          # VNC access password
  - VNC_RESOLUTION=1280x720          # Display resolution
  - START_BATTLENET=true              # Auto-start Battle.net
```

### SSL Configuration
- SSL certificates in `./ssl/` directory
- Let's Encrypt support with auto-renewal
- Self-signed certificates for development

## 🔍 Troubleshooting

### Common Issues

1. **VNC Not Loading**
   ```bash
   docker restart starcraft-vnc
   ```

2. **High CPU Usage**
   ```bash
   docker stats starcraft-vnc
   ```

3. **Port Conflicts**
   ```bash
   # Check port usage
   sudo ss -tlnp | grep :80
   ```

### Health Checks
```bash
# Service health
curl -f http://localhost/health

# VNC availability
curl -I http://localhost:6080/
```

## 📁 Directory Structure

```
starcraft-battlenet/
├── docker-compose.yml          # Main deployment file
├── nginx/
│   ├── nginx.conf           # Nginx main config
│   ├── conf.d/
│   │   └── simple.conf     # Simple web server config
│   └── ssl/               # SSL certificates
├── web/
│   └── index.html         # Gaming portal interface
└── scripts/
    ├── show-status.sh     # Status monitoring
    └── setup-ssl.sh      # SSL certificate setup
```

## 🌟 Advanced Features

### Custom Gaming Environment
- **Wine Configuration** for Windows game compatibility
- **Graphics Optimization** for gaming performance
- **Audio Support** for game audio
- **File Persistence** for game saves

### Multi-player Support
- **Session Isolation** for multiple users
- **Dynamic Resource Allocation**
- **Load Balancing** for high availability

## 📈 Monitoring & Analytics

- **Real-time Metrics** via Docker stats
- **Performance Tracking** with Grafana integration
- **Log Aggregation** for debugging
- **Health Monitoring** with automated alerts

## 🔮 Development

### Local Development
```bash
# Start development environment
docker-compose -f docker-compose.dev.yml up
```

### Building Custom Images
```bash
# Build Battle.net container
docker build -t custom-battlenet ./battlenet-container
```

## 📝 License

MIT License - See [LICENSE](LICENSE) file for details.

## 🤝 Contributing

1. Fork the repository
2. Create feature branch
3. Submit pull request with detailed description

---

**Status:** ✅ Production Ready  
**Last Updated:** 2025-12-29  
**Maintainer:** Infrastructure Team