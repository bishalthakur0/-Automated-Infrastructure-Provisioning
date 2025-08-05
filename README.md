# Automated Infrastructure Provisioning

## Objective
To design and implement an automated, scalable, and secure cloud infrastructure provisioning system using Infrastructure as Code (IaC) principles with Terraform. The system should allow for modular, reusable components, version-controlled deployments, and CI/CD-enabled validation and rollback.

## Problem Statement
Manual cloud infrastructure setup is error-prone, inconsistent, and non-repeatable. DevOps teams require a standardized and automated method to spin up consistent environments (dev/stage/prod) securely and efficiently.

## Goals and Success Criteria
- **Provision AWS infrastructure via Terraform**: Verified via `terraform apply` and successful AWS resource creation.
- **Ensure modularity and reusability**: All major components (VPC, EC2, S3) are split into Terraform modules.
- **Enable CI/CD for infrastructure code**: Git-based pipeline with validation (`terraform validate`, `plan`).
- **Support rollback and environment consistency**: State management using remote backend and Git version history.

## Features
### Terraform Modules
- **VPC Module**: Creates isolated VPC with public/private subnets, route tables, and gateways.
- **EC2 Module**: Spins up EC2 instances with SSH access, IAM roles, and security groups.
- **S3 Module**: Creates versioned S3 buckets with encryption and access policies.

### CI/CD Pipeline
- Git-based automation for `terraform fmt`, `validate`, and `plan`.
- Pull request triggers with validation checks.
- Rollback via `terraform destroy` or previous version re-apply.

### Environment Support
- Parameterized deployment for dev/staging/production via `.tfvars`.
- Remote state management using S3 + DynamoDB locking.

## Non-Functional Requirements
- **Security**: Least privilege IAM roles, encrypted S3 buckets, no hardcoded secrets.
- **Scalability**: Module structure supports addition of services like RDS, ALB.
- **Portability**: Runs on any system with Terraform installed.
- **Maintainability**: Code linting, structure, and documentation for ease of updates.

## Tools and Technologies
- **Terraform**: Infrastructure provisioning
- **AWS**: Cloud platform (VPC, EC2, S3, IAM)
- **Git**: Version control
- **Bash**: Automation scripts
- **GitHub Actions / Jenkins**: CI/CD for infra code

## Next Steps
1. **Configure AWS Credentials**: Ensure your AWS CLI is configured with appropriate credentials and permissions to create S3 buckets and DynamoDB tables.
2. **Run Setup Script**: Execute the `setup.sh` script to prepare your AWS environment for Terraform. On Windows, you can run this using Git Bash or WSL:
   ```bash
   ./setup.sh
   ```
   Alternatively, you can run the commands inside the `setup.sh` file directly in your PowerShell terminal.
3. **Initialize Terraform**: Navigate to the project root directory in your terminal and run:
   ```bash
   terraform init
   ```
4. **Plan and Apply**: Review the plan and apply the changes:
   ```bash
   terraform plan
   terraform apply
   ```