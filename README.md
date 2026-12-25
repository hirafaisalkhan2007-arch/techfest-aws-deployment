# Tech Fest Automated Website Deployment on AWS

Infrastructure as Code using Terraform and Ansible.

## Architecture
- VPC (10.0.0.0/16) with 2 public subnets in different AZs
- Internet Gateway + Route Table
- Security Group: SSH from my IP only, HTTP from anywhere
- 2 Ubuntu EC2 instances (t2.micro) behind an Application Load Balancer
- Remote Terraform state in S3 (`techfest-tfstate-007`)
- Ansible configures Nginx on each server and deploys the Tech Fest page

## Decisions
(To be filled in)
