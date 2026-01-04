#!/bin/bash

set -e

echo "🚀 Deploying Observability Stack to Kubernetes..."

# Check prerequisites
if ! command -v kubectl &> /dev/null; then
    echo "❌ kubectl is not installed. Please install it first."
    exit 1
fi

# Create namespace
echo "📦 Creating namespace..."
kubectl create namespace observability --dry-run=client -o yaml | kubectl apply -f -

# Deploy Prometheus
if [ -d "k8s/prometheus" ]; then
    echo "📦 Deploying Prometheus..."
    kubectl apply -f k8s/prometheus/ -n observability
fi

# Deploy Grafana
if [ -d "k8s/grafana" ]; then
    echo "📦 Deploying Grafana..."
    kubectl apply -f k8s/grafana/ -n observability
fi

# Deploy Loki
if [ -d "k8s/loki" ]; then
    echo "📦 Deploying Loki..."
    kubectl apply -f k8s/loki/ -n observability
fi

# Deploy Jaeger
if [ -d "k8s/jaeger" ]; then
    echo "📦 Deploying Jaeger..."
    kubectl apply -f k8s/jaeger/ -n observability
fi

echo "✅ Deployment complete!"
echo ""
echo "📊 Check status:"
echo "   kubectl get pods -n observability"
echo ""
echo "🌐 Access services:"
echo "   kubectl port-forward -n observability svc/grafana 3000:3000"
echo "   kubectl port-forward -n observability svc/prometheus 9090:9090"

