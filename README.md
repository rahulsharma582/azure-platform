# Azure Platform Foundation

[![Terraform](https://img.shields.io/badge/Terraform-IaC-623CE4?logo=terraform&logoColor=white)](https://developer.hashicorp.com/terraform)
[![Azure](https://img.shields.io/badge/Microsoft%20Azure-Cloud-0078D4?logo=microsoftazure&logoColor=white)](https://azure.microsoft.com/)
[![CI](https://img.shields.io/badge/CI-GitHub%20Actions-2088FF?logo=githubactions&logoColor=white)](https://github.com/features/actions)

A modular Terraform project for provisioning foundational Azure platform resources.

## What it provisions

The environment root at `Enviornment/` composes modules for:

- Resource Groups
- Virtual Networks
- Subnets
- Network Security Groups
- Linux Virtual Machines

Reusable modules are stored under `Module/`. The existing directory capitalization is preserved; Linux CI paths are case-sensitive.

## Architecture

```mermaid
flowchart TB
  Root[Enviornment Terraform Root] --> RG[Resource Group Module]
  Root --> VNet[Virtual Network Module]
  Root --> Subnet[Subnet Module]
  Root --> NSG[Network Security Group Module]
  Root --> VM[Virtual Machine Module]
  VM --> Azure[Azure Subscription]
```

## Prerequisites

- Terraform CLI
- Azure CLI
- Azure subscription and least-privilege permissions
- A local or remote Terraform backend appropriate for the environment

## Validate

From the repository root:

```bash
cd Enviornment
terraform init -backend=false
terraform fmt -check -recursive
terraform validate
```

For a real plan, configure Azure authentication and the intended backend first:

```bash
terraform init
terraform plan
```

## CI workflow

The GitHub Actions workflow is maintained under `.github/workflows/`. CI should validate formatting and configuration without requiring production credentials. Azure plan/apply operations should be separate, use federated identity, and require environment approval before apply.

## Security practices

- Use a remote Azure Storage backend with restricted data-plane access for shared state.
- Never commit populated `.tfvars`, passwords, private keys or state files.
- Use SSH key authentication for Linux VMs.
- Restrict NSG rules to approved source ranges and required ports.
- Run Checkov or another IaC scanner before deployment.

## Current scope

This repository is a Terraform platform foundation. Review module inputs and environment values before deploying; a successful validation does not mean Azure resources have been provisioned.

## License

See [LICENSE](LICENSE).
