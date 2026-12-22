# Reusable AWS Infrastructure Using Terraform Modules

## Project Overview

This project demonstrates reusable AWS infrastructure
configuration using Terraform modules.

A common VPC module is used across multiple environments
with different input variables.

The goal is to standardize infrastructure configuration,
reduce code duplication, and improve consistency.

## Technologies Used

- AWS
- Terraform
- Terraform Modules
- Git
- GitHub
- Visual Studio Code

## Infrastructure Components

- AWS VPC
- Public Subnet
- Private Subnet
- Internet Gateway
- Public Route Table
- Route Table Association

## Environments

| Environment | Client | VPC CIDR |
|-------------|--------|----------|
| DEV | Client A | 10.10.0.0/16 |
| TEST | Client B | 10.20.0.0/16 |

## Project Structure

- modules/vpc: Reusable VPC module
- environments/dev: Development environment
- environments/test: Test environment

## Key Features

- Reusable Terraform modules
- Environment-specific input variables
- Standardized naming conventions
- Resource tagging
- Separate environment configurations
- Infrastructure as Code

## How to Run

1. Install Terraform and AWS CLI.
2. Configure AWS credentials securely.
3. Navigate to an environment folder.
4. Copy `terraform.tfvars.example` to `terraform.tfvars`.
5. Run:

```bash
terraform init
terraform fmt
terraform validate
terraform plan
```

## Deployment Safety

This project has been validated using Terraform plan.

No AWS infrastructure was deployed.

`terraform apply` was intentionally not executed
to avoid unnecessary AWS resource charges.

## Author

Gayatri Pangare