# Kubernetes Security Hardening Kit

[![Kubernetes](https://img.shields.io/badge/Kubernetes-%3E%3D1.20-326CE5?logo=kubernetes)](https://kubernetes.io)
[![OPA](https://img.shields.io/badge/OPA-Gatekeeper-00979D?logo=open-policy-agent)](https://www.openpolicyagent.org)
[![Security](https://img.shields.io/badge/Security-Hardening-red)]()
[![License](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)

> **Production-ready Kubernetes security baseline** - Pod Security Standards, Network Policies, RBAC, and OPA Gatekeeper policies.

## 🎯 What This Provides

- ✅ **Pod Security Standards** - Restricted security context
- ✅ **Network Policies** - Default deny, microsegmentation
- ✅ **RBAC Templates** - Least privilege roles
- ✅ **OPA Gatekeeper Policies** - Admission control
- ✅ **Security Audit Script** - Find vulnerabilities
- ✅ **Security Checklist** - Best practices guide

## 🚀 Quick Start

### Run Security Audit

```bash
# Clone repository
git clone https://github.com/varisha256/k8s-security-hardening.git
cd k8s-security-hardening

# Run security audit (read-only)
./scripts/security-audit.sh
```

### Apply Security Hardening

```bash
# Apply Pod Security Standards
kubectl apply -f manifests/01-pod-security-standards.yaml

# Apply Network Policies
kubectl apply -f manifests/02-network-policies.yaml

# Apply RBAC roles
kubectl apply -f manifests/03-rbac-roles.yaml
```

## 📋 Security Controls

### 1. Pod Security Standards

Enforces restricted security context:

```yaml
securityContext:
  runAsNonRoot: true
  runAsUser: 1000
  allowPrivilegeEscalation: false
  readOnlyRootFilesystem: true
  capabilities:
    drop: ["ALL"]
```

### 2. Network Policies

- Default deny all ingress/egress
- Allow DNS egress (required)
- Allow specific namespace communication
- Allow internal namespace traffic

### 3. RBAC

- Read-only roles
- Deployment manager roles
- ServiceAccount with token disabled
- Cluster-wide read access (controlled)

### 4. OPA Gatekeeper

- Require labels on pods
- Deny privileged containers
- Require non-root users
- Custom policies support

## 🔍 Security Audit Checks

The audit script checks for:

| # | Check | Severity |
|---|-------|----------|
| 1 | Privileged containers | Critical |
| 2 | Running as root | High |
| 3 | ServiceAccount token auto-mount | Medium |
| 4 | Host network usage | High |
| 5 | Host PID namespace | High |
| 6 | Missing resource limits | Medium |
| 7 | Cluster-admin bindings | Critical |
| 8 | Default ServiceAccount usage | Medium |
| 9 | Secrets in environment variables | Low |
| 10 | Network Policies coverage | High |

## 📁 Project Structure

```
k8s-security-hardening/
├── manifests/
│   ├── 00-namespace.yaml
│   ├── 01-pod-security-standards.yaml
│   ├── 02-network-policies.yaml
│   └── 03-rbac-roles.yaml
├── policies/
│   └── opa-gatekeeper-policies.yaml
├── scripts/
│   └── security-audit.sh
├── docs/
│   └── security-checklist.md
└── README.md
```

## 🔒 Security Best Practices

### Workload Security

- [ ] Run containers as non-root
- [ ] Use read-only root filesystem
- [ ] Drop all capabilities
- [ ] Set resource limits
- [ ] Use specific image tags
- [ ] Scan images for vulnerabilities

### Network Security

- [ ] Enable Network Policies
- [ ] Default deny all traffic
- [ ] Allow only required communication
- [ ] Use encryption (mTLS)
- [ ] Segment by namespace

### Access Control

- [ ] Use RBAC with least privilege
- [ ] Disable ServiceAccount token auto-mount
- [ ] Use dedicated ServiceAccounts
- [ ] Audit cluster-admin bindings
- [ ] Enable audit logging

### Cluster Security

- [ ] Enable Pod Security Admission
- [ ] Use OPA Gatekeeper
- [ ] Enable encryption at rest
- [ ] Secure etcd
- [ ] Regular security updates

## 🛠️ OPA Gatekeeper Installation

```bash
# Install OPA Gatekeeper
kubectl apply -f https://raw.githubusercontent.com/open-policy-agent/gatekeeper/master/deploy/gatekeeper.yaml

# Apply policies
kubectl apply -f policies/opa-gatekeeper-policies.yaml
```

## 📊 Security Checklist

See `docs/security-checklist.md` for a comprehensive security checklist covering:

- Cluster Configuration
- Network Security
- Workload Security
- Access Control
- Monitoring & Logging
- Incident Response

## 🔗 Related Resources

- [Kubernetes Security Best Practices](https://kubernetes.io/docs/concepts/security/)
- [NSA/CISA Kubernetes Hardening Guide](https://media.defense.gov/2022/Aug/29/2003066362/-1/-1/0/CTR_KUBERNETES_HARDENING_GUIDANCE_1.2_20220829.PDF)
- [CIS Kubernetes Benchmark](https://www.cisecurity.org/benchmark/kubernetes)
- [OWASP Kubernetes Security Cheat Sheet](https://cheatsheetseries.owasp.org/cheatsheets/Kubernetes_Security_Cheat_Sheet.html)

## 📄 License

MIT License - see [LICENSE](LICENSE) file.

## 👤 Author

**Varisha Karim P MD**
- Lead Cloud & DevOps Engineer
- Certifications: AWS SAA, GCP ACE, Terraform Associate, KCSA
- LinkedIn: [varisha-karim-cloud-devops](https://linkedin.com/in/varisha-karim-cloud-devops)

---

<div align="center">

**Found this useful?** ⭐ Star this repository!

</div>
