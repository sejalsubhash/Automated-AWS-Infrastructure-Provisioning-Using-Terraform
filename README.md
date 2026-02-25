
# Terraform AWS Multi-AZ Infrastructure Deployment

## 📌 Project Overview

This project provisions a highly available AWS infrastructure using Terraform.

The architecture includes:

- Custom VPC
- 2 Availability Zones
- Public and Private Subnets
- Internet Gateway
- Route Tables
- Security Group
- EC2 Instances (2)
- SSH Key Pair
- Outputs for Instance IDs and Public IPs

---

## 🧱 Infrastructure Components

### 🌐 VPC
- CIDR: 10.0.0.0/16

### 🌍 Availability Zones
- AZ 1
- AZ 2

### 📦 Public Subnets
- 10.0.1.0/24 (AZ 1)
- 10.0.2.0/24 (AZ 2)
- Auto-assign Public IP Enabled

### 🔒 Private Subnets
- 10.0.3.0/24 (AZ 1)
- 10.0.4.0/24 (AZ 2)

### 🌐 Internet Gateway
- Attached to VPC
- Public Route Table configured

### 🖥️ EC2 Instances
- 2 Instances (Multi-AZ)
- Instance Type: t3.micro
- SSH Access via Key Pair
- Security Group Attached

---

## 📂 Project Structure

```

terraform-project/
│
├── main.tf
├── variables.tf
├── terraform.tfvars
├── outputs.tf
├── terraform.tf
└── README.md

````

---

## ⚙️ Prerequisites

- Terraform installed
- AWS CLI configured
- Valid AWS credentials
- SSH key pair (.pub file)

---

## 🚀 Deployment Steps

### 1️⃣ Initialize Terraform

```bash
terraform init
````

### 2️⃣ Validate Configuration

```bash
terraform validate
```

### 3️⃣ Review Execution Plan

```bash
terraform plan
```

### 4️⃣ Apply Configuration

```bash
terraform apply
```

After successful apply, Terraform will output:

* EC2 Instance IDs
* Public IP Addresses
* VPC ID

---

## 🧹 Destroy Infrastructure

To clean up resources:

```bash
terraform destroy
```


---

## 🛠️ Key Terraform Features Used

* Variables for flexible configuration
* `count` to create multiple EC2 instances
* Data source to fetch latest AMI
* Output values
* Multi-AZ deployment
* Infrastructure as Code (IaC)




