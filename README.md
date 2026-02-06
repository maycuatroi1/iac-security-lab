# Lab 4: IaC Security & Policy as Code (Answer Key)

## Overview
This repository is the **answer key** for Lab 4 of Chapter 9 (Secure CI/CD).

Students learn to scan Infrastructure as Code (IaC) for misconfigurations using Checkov and enforce custom organizational policies using OPA (Open Policy Agent) with Conftest.

## Branches

### `main` — Fixed Solution
- S3 bucket with `acl = "private"` (secure)
- Security group with restricted ingress (SSH only from specific CIDR)
- All resources tagged with `CostCenter`
- **Expected result: All pipeline jobs pass (green)**

### `vulnerable` — Misconfigured Infrastructure
Contains intentional IaC misconfigurations:
- S3 bucket with `acl = "public-read"` → **triggers Checkov CKV_AWS_20**
- Security group with `cidr_blocks = ["0.0.0.0/0"]` → **triggers Checkov CKV_AWS_24**
- Missing `CostCenter` tag → **triggers OPA policy denial**
- **Expected result: Pipeline FAILS at iac-scan and policy-check jobs**

## Pipeline Jobs (`ci.yml`)
1. **iac-scan** — Checkov action scanning `infra/` directory
2. **policy-check** — Conftest with custom OPA policy

## OPA Policy (`policy/s3.rego`)
- Denies S3 buckets without a `CostCenter` tag

## How to Use
1. Fork this repository
2. Switch to `vulnerable` branch to see security gates catch misconfigurations
3. Switch back to `main` to see a clean, passing pipeline
