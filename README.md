# Nookwell — Automated Cloud & Container Deployment Pipeline

An end-to-end DevOps project demonstrating how to containerize a static web application and automate cloud infrastructure provisioning and server configuration on **AWS** using **Docker**, **Terraform**, and **Ansible**.

---

## Architecture & Workflow

```text
[Local Code] ──▶ [Docker Hub Image] ──▶ [Terraform (AWS EC2)] ──▶ [Ansible (Container Deploy)]
```

1. **Containerization (`app/`):** Packages the Nookwell web application into a lightweight `nginx:alpine` Docker image.
2. **Infrastructure Provisioning (`infra/`):** Uses Terraform to automatically provision an AWS EC2 instance and configure Security Group rules (ports `22` for SSH and `80` for HTTP).
3. **Configuration Management (`ansible/`):** Uses Ansible playbooks to connect to the newly created EC2 instance, install Docker, pull the container image, and run the application.

---

## Tech Stack

* **Cloud Provider:** Amazon Web Services (AWS EC2, Security Groups)
* **Infrastructure as Code (IaC):** Terraform
* **Configuration Management:** Ansible
* **Containerization:** Docker (`nginx:alpine`)
* **Version Control:** Git & GitHub

---

## Repository Structure

```text
nookwell-devops/
├── app/
│   ├── Dockerfile            # Lightweight Nginx container setup
│   ├── index.html            # Main web application entry point
│   └── assets/               # CSS, JavaScript, fonts, and optimized WebP images
├── infra/
│   ├── main.tf               # AWS EC2 instance and Security Group definitions
│   └── .terraform.lock.hcl   # Provider dependency lock file
├── ansible/
│   ├── ansible.cfg           # Ansible configuration settings
│   ├── hosts.ini             # Target EC2 server inventory
│   └── deploy.yml            # Playbook to install Docker and deploy the container
├── .gitignore                # Excludes .tfstate, .terraform/, and private SSH keys
└── README.md                 # Project documentation
```

---

## How to Reproduce This Deployment

### 1. Build and Push the Docker Image
```bash
cd app
docker build -t <your-dockerhub-username>/nookwell-app:latest .
docker push <your-dockerhub-username>/nookwell-app:latest
```

### 2. Provision AWS Infrastructure with Terraform
```bash
cd ../infra
terraform init
terraform apply -auto-approve
```
*Note the public IP address of the provisioned EC2 instance and update `ansible/hosts.ini`.*

### 3. Configure Server & Deploy via Ansible
```bash
cd ../ansible
ansible-playbook -i hosts.ini deploy.yml
```
Once complete, visit `http://<EC2-PUBLIC-IP>` in your browser to view the live Nookwell site.

### 4. Tear Down Resources
To avoid ongoing AWS charges after testing:
```bash
cd ../infra
terraform destroy -auto-approve
```

---

## Security Practices
* Sensitive files including AWS private SSH keys (`*.pem`, `*.key`) and Terraform state files (`*.tfstate*`) are excluded from version control via `.gitignore`.
