# AWS Network Foundation | Terraform

[![CI](https://github.com/ppsudipta/aws-network-foundation-terraform/actions/workflows/validate.yml/badge.svg?branch=main)](https://github.com/ppsudipta/aws-network-foundation-terraform/actions/workflows/validate.yml)

Reusable AWS network infrastructure for segmented, multi-Availability-Zone workloads. The implementation targets production engineering standards while remaining an independently maintained reference implementation.

## System overview

```mermaid
flowchart TD
A[VPC] --> B[Public subnets across zones]
A --> C[Isolated private subnets]
B --> D[Public route table]
D --> E[Internet gateway]
C --> F[No external default route]
```

## Architecture
- Two or more distinct Availability Zones with explicit public and isolated private subnets.
- Public routing through an Internet Gateway; private routes have no internet default route.
- Automatic public IP assignment disabled. Restricted source CIDRs and HTTPS egress to private application tiers.
- Parameterized resource naming and subnet layout; input topology precondition.
- Credential-free mocked plan tests and Terraform validation in CI.

## Delivery workflow
```sh
cp terraform.tfvars.example terraform.tfvars
terraform init
terraform fmt
terraform validate
terraform test
terraform plan -out=network.tfplan
# Review identity, region, change set and cost before applying:
terraform apply network.tfplan
```

Replace the documentation-only ingress CIDR with approved network ranges. No NAT, ALB or workloads are provisioned by default. Enable the optional S3 gateway endpoint and supply a centrally governed S3 flow-log destination when required; assess charges and destination permissions. For a public application use an approved ingress tier, TLS, appropriate application and data security groups, and monitored egress.

## Operational readiness
Use an encrypted remote state backend with locking, a dedicated deployment identity, reviewed plans and separate environment state. Check overlapping networks before integrating peered environments. Configure optional flow logs and central retention as required by organizational policy. Verify routes and reachability after deployment; destroy only a reviewed disposable environment.

## Validation
CI runs format, configuration validation and a mocked provider plan test. No actual AWS resource provisioning, live traffic, or employer usage is claimed. Review the Actions results before treating a release as validated.

[Operations and release contract](docs/operations.md) · [Validation workflow](.github/workflows/validate.yml)

## Decision record

Keep private subnets isolated by default. This avoids an implicit internet path and NAT charges. Workloads that need external packages require reviewed endpoints or an explicit egress design.
