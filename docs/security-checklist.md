# Kubernetes Security Checklist

## Cluster Configuration
- [ ] Enable Pod Security Admission controller
- [ ] Enable audit logging
- [ ] Encrypt secrets at rest
- [ ] Secure etcd with TLS and authentication
- [ ] Disable anonymous authentication
- [ ] Use private networking for control plane

## Network Security
- [ ] Enable Network Policies
- [ ] Implement default deny policies
- [ ] Use CNI with network policy support
- [ ] Enable mTLS for service mesh
- [ ] Restrict ingress/egress traffic
- [ ] Use private endpoints where possible

## Workload Security
- [ ] Run containers as non-root
- [ ] Use read-only root filesystem
- [ ] Drop all Linux capabilities
- [ ] Set CPU and memory limits
- [ ] Use specific image tags (not :latest)
- [ ] Scan images for vulnerabilities
- [ ] Use distroless/minimal base images
- [ ] Enable seccomp profiles
- [ ] Use AppArmor profiles

## Access Control
- [ ] Implement RBAC with least privilege
- [ ] Disable ServiceAccount token auto-mount
- [ ] Create dedicated ServiceAccounts
- [ ] Audit cluster-admin bindings
- [ ] Use short-lived tokens
- [ ] Enable MFA for kubectl access

## Monitoring & Logging
- [ ] Enable audit logging
- [ ] Collect pod and node logs
- [ ] Monitor API server access
- [ ] Set up security alerts
- [ ] Track privileged operations
- [ ] Monitor network traffic

## Secrets Management
- [ ] Use external secrets manager
- [ ] Rotate secrets regularly
- [ ] Don't store secrets in environment variables
- [ ] Use sealed secrets or external secrets
- [ ] Audit secret access

## Incident Response
- [ ] Document security procedures
- [ ] Have rollback plans
- [ ] Test backup and restore
- [ ] Maintain security runbooks
- [ ] Regular security drills
