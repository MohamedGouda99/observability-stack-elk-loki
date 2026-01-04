# Complete Observability Stack with ELK/Loki

## 🚀 Project Overview

This project demonstrates a complete observability stack using ELK (Elasticsearch, Logstash, Kibana) and Loki/Promtail/Grafana for logging, monitoring, and distributed tracing. It includes Prometheus for metrics, Grafana dashboards, and comprehensive alerting.

## 📋 Features

- **ELK Stack**: Elasticsearch, Logstash, Kibana for log aggregation
- **Loki Stack**: Loki, Promtail, Grafana for log aggregation
- **Prometheus**: Metrics collection and storage
- **Grafana**: Visualization and dashboards
- **Distributed Tracing**: Jaeger integration
- **Alerting**: Alertmanager for notifications
- **Service Discovery**: Automatic target discovery
- **Multi-Environment**: Support for multiple environments

## 🏗️ Architecture

```
┌─────────────────────────────────────┐
│      Application Services           │
└──────────────┬──────────────────────┘
               │
    ┌──────────┼──────────┐
    │          │          │
┌───▼───┐ ┌───▼───┐ ┌───▼───┐
│Promtail│ │Promtail│ │Promtail│
└───┬───┘ └───┬───┘ └───┬───┘
    │          │          │
    └──────────┼──────────┘
               │
    ┌──────────┼──────────┐
    │          │          │
┌───▼───┐ ┌───▼───┐ ┌───▼───┐
│ Loki  │ │Prometheus│ │Jaeger │
└───┬───┘ └───┬───┘ └───┬───┘
    │          │          │
    └──────────┼──────────┘
               │
         ┌─────▼─────┐
         │  Grafana  │
         └───────────┘
```

## 📁 Project Structure

```
.
├── prometheus/
│   ├── prometheus.yml
│   ├── alerts.yml
│   └── rules.yml
├── grafana/
│   ├── dashboards/
│   │   ├── kubernetes.json
│   │   └── application.json
│   └── datasources/
│       ├── prometheus.yml
│       └── loki.yml
├── loki/
│   ├── loki-config.yml
│   └── promtail-config.yml
├── elk/
│   ├── elasticsearch/
│   │   └── elasticsearch.yml
│   ├── logstash/
│   │   └── logstash.conf
│   └── kibana/
│       └── kibana.yml
├── jaeger/
│   └── jaeger-config.yml
├── docker-compose.yml
├── k8s/
│   ├── prometheus/
│   ├── grafana/
│   ├── loki/
│   └── jaeger/
├── scripts/
│   ├── setup.sh
│   └── deploy.sh
└── README.md
```

## 🛠️ Prerequisites

- Docker and Docker Compose
- Kubernetes cluster (optional)
- kubectl configured (optional)
- 8GB+ RAM recommended

## 🚀 Quick Start

### 1. Clone the Repository

```bash
git clone <your-repo-url>
cd 6-observability-stack-elk-loki
```

### 2. Start with Docker Compose

```bash
docker-compose up -d
```

This will start:
- Prometheus (port 9090)
- Grafana (port 3000)
- Loki (port 3100)
- Promtail
- Elasticsearch (port 9200)
- Logstash
- Kibana (port 5601)
- Jaeger (port 16686)

### 3. Access Dashboards

- **Grafana**: http://localhost:3000 (admin/admin)
- **Prometheus**: http://localhost:9090
- **Kibana**: http://localhost:5601
- **Jaeger**: http://localhost:16686

### 4. Deploy to Kubernetes

```bash
chmod +x scripts/deploy.sh
./scripts/deploy.sh
```

## 📝 Configuration

### Prometheus Configuration

```yaml
# prometheus/prometheus.yml
global:
  scrape_interval: 15s
  evaluation_interval: 15s

scrape_configs:
  - job_name: 'kubernetes-pods'
    kubernetes_sd_configs:
    - role: pod
```

### Loki Configuration

```yaml
# loki/loki-config.yml
auth_enabled: false
server:
  http_listen_port: 3100
```

### Grafana Data Sources

Data sources are automatically configured:
- Prometheus: http://prometheus:9090
- Loki: http://loki:3100
- Jaeger: http://jaeger:16686

## 🔒 Security Features

- **Authentication**: Grafana authentication
- **TLS**: Encrypted connections
- **RBAC**: Role-based access control
- **Network Policies**: Kubernetes network policies

## 📊 Dashboards

### Pre-configured Dashboards

1. **Kubernetes Cluster**: Cluster metrics and health
2. **Application Metrics**: Application performance
3. **Logs Dashboard**: Centralized log viewing
4. **Tracing Dashboard**: Distributed tracing visualization

### Custom Dashboards

Create custom dashboards in `grafana/dashboards/`

## 🚨 Alerting

### Alert Rules

Configured in `prometheus/alerts.yml`:

```yaml
groups:
- name: application
  rules:
  - alert: HighErrorRate
    expr: rate(http_requests_total{status=~"5.."}[5m]) > 0.05
    for: 5m
    annotations:
      summary: "High error rate detected"
```

### Alertmanager

Configure notifications:
- Email
- Slack
- PagerDuty
- Webhook

## 🧪 Testing

### Test Log Collection

```bash
# Generate test logs
docker run --rm -it alpine sh -c "while true; do echo 'Test log message'; sleep 1; done"
```

### Test Metrics

```bash
# Query Prometheus
curl http://localhost:9090/api/v1/query?query=up
```

## 📚 Additional Resources

- [Prometheus Documentation](https://prometheus.io/docs/)
- [Grafana Documentation](https://grafana.com/docs/)
- [Loki Documentation](https://grafana.com/docs/loki/)
- [ELK Stack Documentation](https://www.elastic.co/guide/)

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Submit a pull request

## 📄 License

MIT License

## 👤 Author

Your Name - DevOps Engineer

