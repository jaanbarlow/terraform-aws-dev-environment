# Terraform AWS Development Environment

This Terraform project provisions a basic AWS development environment in the `eu-north-1` region using the AWS provider version 6.0+.

## Overview

The project sets up:
- **EC2 Instance**: A Ubuntu instance for development work
- **Networking**: VPC, subnet, internet gateway, and route tables
- **Security Group**: Inbound/outbound rules for instance access
- **Key Pair**: SSH key pair for secure instance access
- **User Data**: Automated Docker installation script on instance launch

## Files

- [main.tf](main.tf) - Core AWS resources (EC2, VPC, networking, security groups, key pair)
- [providers.tf](providers.tf) - Terraform and AWS provider configuration
- [variables.tf](variables.tf) - Variable definitions
- [outputs.tf](outputs.tf) - Output values (instance public IP)
- [data_sources.tf](data_sources.tf) - Ubuntu AMI data source
- [userdata.tpl](userdata.tpl) - User data script for Docker installation
- [mac-ssh-config.tpl](mac-ssh-config.tpl) - SSH config template

## Configuration

The project is configured to:
- Use AWS region: **eu-north-1**
- Use AWS profile: **jaan** (credentials from `~/.aws/credentials`)
- Deploy the latest Ubuntu 20.04 LTS AMI
- Install Docker and Docker CLI on instance startup

## Requirements

- Terraform 1.14.4+
- AWS CLI configured with profile `jaan`
- SSH key pair configured in AWS

## Usage

```bash
terraform init
terraform plan
terraform apply