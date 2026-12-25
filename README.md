# Tech Fest 2026 — Automated Website Deployment on AWS

**Course:** Cloud Computing Lab (BSE-V)  
**University:** Fatima Jinnah Women University, Rawalpindi  
**Reg No:** 007  

Infrastructure as Code using **Terraform** and **Ansible**.

## Architecture
- VPC `10.0.0.0/16` with 2 public subnets (`10.0.1.0/24`, `10.0.2.0/24`) in different AZs (`us-east-1a`, `us-east-1b`)
- Internet Gateway + Route Table (`0.0.0.0/0 → IGW`)
- Security Group: SSH (22) from my IP (`154.192.13.134/32`) only; HTTP (80) from anywhere
- 2 Ubuntu 22.04 EC2 instances (`t2.micro`) behind an AWS Application Load Balancer
- Remote Terraform state stored in S3 bucket `techfest-tfstate-007` (encrypted + versioned)
- Ansible installs Nginx and deploys the Tech Fest page using `template` module so each server shows its own `inventory_hostname` and `ansible_hostname`

## Open-Ended Decisions

### 1. Network Design
- **VPC CIDR:** `10.0.0.0/16` gives plenty of IP space for future subnets.
- **2 public subnets** in two different AZs for high availability.
- **Internet Gateway + public route table** attached to both subnets since the site is public-facing.

### 2. Web Server & File Delivery
- **Nginx** chosen for low memory usage on `t2.micro` and fast static file serving.
- **Ansible `template` module** delivers `index.html` so hostname variables render per server.

### 3. Secrets & Cost Control
- Private key `techfest-key-007.pem` and `terraform.tfvars` are in `.gitignore` and never pushed.
- Terraform state is in S3 (not Git), encrypted and versioned.
- `t2.micro` (free tier) validated in `variables.tf`.
- All resources tagged `Project = techfest`; entire stack destroyed with `terraform destroy` when done.

### 4. Extra Feature
- **GitHub Actions workflow** `.github/workflows/terraform-validate.yml` runs `terraform fmt -check`, `terraform init -backend=false`, and `terraform validate` automatically on push.

## Prerequisites
1. IAM user `techfest-deployer` (AdministratorAccess) configured with `aws configure`
2. EC2 Key Pair `techfest-key-007`
3. S3 bucket `techfest-tfstate-007` with versioning enabled

## Idempotency Verified
- Second `ansible-playbook` run: `changed=0` on both hosts
- `terraform plan` after apply: `No changes`

## Cleanup
```bash
cd terraform
terraform destroy -auto-approve
