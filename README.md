# Project 5 – Cloud Monitoring & Recovery (SysOps Portfolio)

![Architecture Diagram](project-5.png)

## Overview

Project 5 demonstrates a **fully monitored and self-recovering EC2 instance** using AWS CloudWatch and a Python auto-restart script. This project showcases **SysOps, monitoring, automation, and infrastructure-as-code** skills in a real-world cloud environment.

The goal is to build **resilient cloud infrastructure** with automated recovery mechanisms, which is essential for roles like Solutions Engineer, Cloud Support Engineer, or Junior SysOps.

---

## Architecture

- **User/Admin** – interacts with the EC2 instance via SSH or applications  
- **Security Group** – protects the EC2 instance from unauthorized access  
- **EC2 Instance (t3.micro)** – live Project 5 server  
- **CloudWatch Alarms** – monitor CPU utilization and instance status  
- **Auto-Restart Script** – Python script that automatically restarts the EC2 instance if it stops  
- **Terraform** – infrastructure managed as code (VPC, Subnet, Security Group, EC2, CloudWatch)

Refer to the diagram above for a visual representation.

---

## Features

- **Infrastructure as Code**: Terraform-managed VPC, Subnet, Security Group, EC2 instance, and CloudWatch alarms  
- **Monitoring & Alerts**: CloudWatch alarms for CPU utilization (>70%) and instance status checks  
- **Automated Recovery**: Python script using Boto3 to restart the EC2 instance if it stops or fails  
- **Free Tier-Compatible**: Uses `t3.micro` for cost-effective testing  
- **Interview-Ready**: Clean architecture, documented steps, fully functional demonstration  

---

## Skills Demonstrated

- AWS EC2, VPC, Subnet, Security Groups  
- AWS CloudWatch metrics & alarms  
- Terraform (Infrastructure as Code)  
- Python scripting with Boto3  
- SysOps automation and monitoring best practices  

---

## Getting Started

### Prerequisites

- AWS account with access to EC2  
- Terraform installed and configured  
- Python 3.x and Boto3 library installed (virtual environment recommended)  

### Setup

1. **Clone the repository**  

```bash
git clone <your-repo-url>
cd project-5-monitoring

