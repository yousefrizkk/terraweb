# 🚀 TerraWeb — Automated Apache Web Server on AWS EC2

Deploy a fully automated Apache web server on AWS EC2 using Terraform — infrastructure as code, zero manual setup.

---

## 📋 Overview

This project provisions the following AWS resources automatically:

- **EC2 Instance** — Ubuntu 22.04 (t3.micro)
- **Security Group** — SSH (your IP only) + HTTP (public)
- **Key Pair** — ED25519 SSH key for secure access
- **Apache2** — Installed and configured via remote provisioner

---

## 🏗️ Architecture

```
Your Machine
     │
     │  terraform apply
     ▼
┌─────────────────────────────────┐
│           AWS (us-east-1)       │
│                                 │
│  ┌──────────────────────────┐   │
│  │  Security Group (dev-sg) │   │
│  │  - Port 22  → Your IP    │   │
│  │  - Port 80  → 0.0.0.0/0  │   │
│  └────────────┬─────────────┘   │
│               │                 │
│  ┌────────────▼─────────────┐   │
│  │   EC2 Instance (t3.micro)│   │
│  │   Ubuntu 22.04           │   │
│  │   Apache2 Web Server     │   │
│  └──────────────────────────┘   │
└─────────────────────────────────┘
```

---

## 📁 Project Structure

```
.
├── instance.tf       # EC2 instance + provisioners
├── instid.tf         # Dynamic AMI lookup + output
├── Keypair.tf        # SSH Key Pair resource
├── providers.tf      # AWS provider configuration
├── SecG.tf           # Security Group + rules
├── vars.tf           # Variables (region, AMI, user)
├── web.sh            # Apache2 installation script
└── .gitignore        # Excludes keys, state, .terraform/
```

---

## ⚙️ Prerequisites

| Tool | Version |
|------|---------|
| [Terraform](https://developer.hashicorp.com/terraform/install) | >= 1.0 |
| [AWS CLI](https://docs.aws.amazon.com/cli/latest/userguide/install-cliv2.html) | >= 2.0 |
| AWS Account | with IAM credentials configured |

---

## 🔑 Setup

### 1. Configure AWS credentials

```bash
aws configure
```

### 2. Generate SSH Key Pair

```bash
ssh-keygen -t ed25519 -f devkey -N ""
```

> ⚠️ Keep `devkey` (private key) safe — never commit it to Git.

### 3. Update your IP in `SecG.tf`

```terraform
cidr_ipv4 = "YOUR_PUBLIC_IP/32"  # get it via: curl ifconfig.me
```

### 4. Initialize Terraform

```bash
terraform init
```

---

## 🚀 Deploy

```bash
# Preview what will be created
terraform plan

# Deploy the infrastructure
terraform apply
```

Type `yes` when prompted.

After apply completes, you'll see the instance public IP in the AWS Console.

---

## ✅ Verify

```bash
# SSH into the instance
ssh -i devkey ubuntu@<PUBLIC_IP>

# Check Apache is running
systemctl status apache2
```

Open your browser at:
```
http://<PUBLIC_IP>
```

You should see the Apache default page ✅

---

## 🧹 Cleanup

To avoid AWS charges, destroy all resources when done:

```bash
terraform destroy
```

---

## 🔒 Security Notes

- SSH access is restricted to **your IP only**
- Private key (`devkey`) is excluded from Git via `.gitignore`
- `terraform.tfstate` is excluded — contains sensitive infrastructure data
- For production: use **remote state** (S3 + DynamoDB) and **Secrets Manager** for keys

---

## 📌 Variables

| Variable | Default | Description |
|----------|---------|-------------|
| `region` | `us-east-1` | AWS region |
| `zone1` | `us-east-1a` | Availability zone |
| `webuser` | `ubuntu` | SSH username |

---

## 🛠️ Built With

- [Terraform](https://www.terraform.io/)
- [AWS EC2](https://aws.amazon.com/ec2/)
- [Ubuntu 22.04 LTS](https://ubuntu.com/)
- [Apache2](https://httpd.apache.org/)
