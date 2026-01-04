#!/bin/bash

set -e

echo "🚀 Setting up Observability Stack..."

# Check prerequisites
if ! command -v docker &> /dev/null; then
    echo "❌ Docker is not installed. Please install it first."
    exit 1
fi

if ! command -v docker-compose &> /dev/null; then
    echo "❌ Docker Compose is not installed. Please install it first."
    exit 1
fi

# Create necessary directories
echo "📦 Creating necessary directories..."
mkdir -p grafana/dashboards
mkdir -p grafana/datasources
mkdir -p prometheus
mkdir -p loki

# Start services
echo "🚀 Starting observability stack..."
docker-compose up -d

# Wait for services to be ready
echo "⏳ Waiting for services to be ready..."
sleep 10

# Check service status
echo "📊 Checking service status..."
docker-compose ps

echo "✅ Observability stack setup complete!"
echo ""
echo "📋 Access Information:"
echo "   Grafana:    http://localhost:3000 (admin/admin)"
echo "   Prometheus: http://localhost:9090"
echo "   Kibana:     http://localhost:5601"
echo "   Jaeger:     http://localhost:16686"
echo "   Loki:       http://localhost:3100"
echo ""
echo "📊 To view logs:"
echo "   docker-compose logs -f"

