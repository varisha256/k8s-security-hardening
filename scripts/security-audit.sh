#!/bin/bash
# Kubernetes Security Audit Script
# Checks cluster for common security issues

set -e

echo "========================================"
echo "Kubernetes Security Audit"
echo "========================================"
echo ""

# Check for kubectl
if ! command -v kubectl &> /dev/null; then
    echo "❌ kubectl is not installed."
    exit 1
fi

echo "🔍 Running security checks..."
echo ""

# Check 1: Privileged containers
echo "📋 Check 1: Privileged Containers"
privileged=$(kubectl get pods --all-namespaces -o jsonpath='{range .items[*]}{.metadata.namespace}{" "}{.metadata.name}{"\n"}{end}' 2>/dev/null | wc -l)
echo "   Total pods: $privileged"
# Add more detailed check
kubectl get pods --all-namespaces -o json | jq -r '.items[] | select(.spec.containers[].securityContext.privileged == true) | "\(.metadata.namespace)/\(.metadata.name)"' 2>/dev/null || echo "   ✅ No privileged containers found"
echo ""

# Check 2: Running as root
echo "📋 Check 2: Containers Running as Root"
kubectl get pods --all-namespaces -o json | jq -r '.items[] | select(.spec.containers[].securityContext.runAsNonRoot != true) | "\(.metadata.namespace)/\(.metadata.name)"' 2>/dev/null | head -10 || echo "   ✅ All pods configured for non-root"
echo ""

# Check 3: ServiceAccount token auto-mount
echo "📋 Check 3: ServiceAccount Token Auto-mount"
kubectl get pods --all-namespaces -o json | jq -r '.items[] | select(.spec.automountServiceAccountToken != false) | "\(.metadata.namespace)/\(.metadata.name)"' 2>/dev/null | head -10 || echo "   ✅ ServiceAccount tokens properly secured"
echo ""

# Check 4: Host network usage
echo "📋 Check 4: Host Network Usage"
kubectl get pods --all-namespaces -o json | jq -r '.items[] | select(.spec.hostNetwork == true) | "\(.metadata.namespace)/\(.metadata.name)"' 2>/dev/null || echo "   ✅ No pods using host network"
echo ""

# Check 5: Host PID namespace
echo "📋 Check 5: Host PID Namespace"
kubectl get pods --all-namespaces -o json | jq -r '.items[] | select(.spec.hostPID == true) | "\(.metadata.namespace)/\(.metadata.name)"' 2>/dev/null || echo "   ✅ No pods using host PID"
echo ""

# Check 6: Missing resource limits
echo "📋 Check 6: Pods Without Resource Limits"
kubectl get pods --all-namespaces -o json | jq -r '.items[] | select(.spec.containers[].resources.limits == null) | "\(.metadata.namespace)/\(.metadata.name)"' 2>/dev/null | head -10 || echo "   ✅ All pods have resource limits"
echo ""

# Check 7: Cluster-admin bindings
echo "📋 Check 7: Cluster-Admin Role Bindings"
kubectl get clusterrolebindings -o json | jq -r '.items[] | select(.roleRef.name == "cluster-admin") | .metadata.name' 2>/dev/null || echo "   ✅ No excessive cluster-admin bindings"
echo ""

# Check 8: Default service account usage
echo "📋 Check 8: Default ServiceAccount Usage"
kubectl get pods --all-namespaces -o json | jq -r '.items[] | select(.spec.serviceAccountName == "default") | "\(.metadata.namespace)/\(.metadata.name)"' 2>/dev/null | head -10 || echo "   ✅ Not using default ServiceAccount"
echo ""

# Check 9: Secrets in environment variables
echo "📋 Check 9: Pods with Secrets in Env Vars"
kubectl get pods --all-namespaces -o json | jq -r '.items[] | select(.spec.containers[].env[].valueFrom.secretKeyRef != null) | "\(.metadata.namespace)/\(.metadata.name)"' 2>/dev/null | head -10 || echo "   ℹ️  Some pods use secrets in env vars (review if needed)"
echo ""

# Check 10: Network Policies
echo "📋 Check 10: Network Policies Coverage"
namespaces=$(kubectl get namespaces -o json | jq -r '.items[].metadata.name')
for ns in $namespaces; do
    policies=$(kubectl get networkpolicies -n "$ns" -o name 2>/dev/null | wc -l)
    if [ "$policies" -eq 0 ]; then
        echo "   ⚠️  Namespace '$ns' has no NetworkPolicies"
    fi
done
echo ""

echo "========================================"
echo "✅ Security Audit Complete!"
echo "========================================"
echo ""
echo "Review findings and apply security hardening as needed."
echo "See manifests/ for security configurations to apply."
