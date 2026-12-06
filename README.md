# SmartPOS – AI-Powered Retail Management System

**SmartPOS** is a cloud-based, AI-powered retail management and Point of Sale (POS) system designed to simplify retail operations through inventory management, billing, sales analytics, customer management, and AI-driven business insights.

The project also demonstrates DevOps practices through containerization, automated deployment, cloud infrastructure provisioning, configuration management, and system monitoring.

## 🚀 Live Demo

**Live Application:** https://pos-system1-xivr.onrender.com/

## 📌 Project Overview

SmartPOS is a full-stack application designed for shop owners and customers.

### Key Features

- Secure user authentication and authorization
- Inventory and product management
- Billing and invoice generation
- Sales history and analytics
- Customer management
- AI/ML-based business insights and predictions
- Admin and customer dashboards
- Cloud deployment and monitoring
- Automated deployment workflows

## 🛠️ Technology Stack

### 1. Frontend
- React.js
- Vite
- Tailwind CSS
- Axios
- React Router DOM
- JavaScript

### 2. Backend
- Python
- FastAPI
- JWT Authentication
- Passlib
- Python-JOSE

### 3. Database
- MongoDB Atlas
- PyMongo

### 4. AI/ML and Data Processing
- Pandas
- NumPy
- Scikit-learn

### 5. DevOps and Cloud Technologies

| Tool | Purpose |
|---|---|
| Git | Version control |
| GitHub | Source code hosting and collaboration |
| Docker | Containerization of application services |
| Docker Compose | Managing frontend, backend, and database containers |
| Jenkins | CI/CD pipeline automation |
| AWS EC2 | Cloud virtual machines for application hosting and monitoring |
| Terraform | Infrastructure provisioning using Infrastructure as Code |
| Ansible | Configuration management and automation |
| Nagios | Server and service monitoring |
| Nginx | Web server and HTTP access to the deployed application |
| Linux (Ubuntu) | Cloud server operating system |
| SSH | Secure remote server access |

## 🏗️ Project Architecture

SmartPOS follows a full-stack architecture with separate frontend, backend, and database services.

- **Frontend:** React application built using Vite.
- **Backend:** FastAPI application providing APIs and business logic.
- **Database:** MongoDB for storing application data.
- **Containerization:** Docker and Docker Compose for managing application services.
- **Cloud Infrastructure:** AWS EC2 instances.
- **Infrastructure Automation:** Terraform and Ansible.
- **CI/CD:** Jenkins for automating build and deployment workflows.
- **Monitoring:** Nagios for monitoring server health and application services.
- **Web Server:** Nginx for serving the frontend application.

## 📂 Project Structure

```text
pos-system/
│
├── backend/
│   ├── app/
│   │   ├── auth/
│   │   ├── models/
│   │   ├── routes/
│   │   ├── schemas/
│   │   ├── utils/
│   │   └── main.py
│   ├── config.py
│   ├── requirements.txt
│   └── Dockerfile
│
├── frontend/
│   ├── public/
│   ├── src/
│   │   ├── components/
│   │   ├── pages/
│   │   └── services/
│   ├── package.json
│   └── Dockerfile
│
├── ansible/
│   ├── playbook.yml
│   ├── nagios-install.yml
│   ├── nrpe-install.yml
│   └── ansible.cfg
│
├── terraform/
│   ├── main.tf
│   ├── provider.tf
│   ├── outputs.tf
│   └── .terraform.lock.hcl
│
├── Jenkinsfile
├── docker-compose.yml
├── run.py
├── README.md
└── .gitignore
```

## ⚙️ DevOps Implementation

### Docker and Docker Compose
- Containerized the frontend and backend services.
- Used Docker Compose to manage multiple application services.
- Simplified application deployment and service management.

### Jenkins CI/CD
- Used Jenkins for CI/CD pipeline automation.
- Automated application build and deployment steps through a Jenkins pipeline.

### AWS EC2
- Used AWS EC2 to host cloud infrastructure.
- Deployed application services on Ubuntu-based cloud instances.
- Configured remote access using SSH.

### Terraform
- Used Terraform to define and provision AWS infrastructure.
- Applied Infrastructure as Code (IaC) practices for repeatable infrastructure management.

### Ansible
- Used Ansible playbooks to automate server configuration.
- Automated monitoring-related installation and configuration tasks.

### Nagios Monitoring
- Configured Nagios for infrastructure and service monitoring.
- Monitored host availability and services such as CPU load, disk usage, memory/swap, SSH, and HTTP.
- Used NRPE for remote host monitoring.

### Nginx
- Configured Nginx to serve the frontend application over HTTP.

## 🔐 Security Practices

- JWT-based authentication.
- Password hashing.
- Environment variables for configuration.
- SSH-based secure server access.
- Sensitive configuration and infrastructure state files excluded through `.gitignore`.

## 🎯 Project Objectives

- Develop a full-stack AI-powered retail management system.
- Implement secure authentication and role-based access.
- Deploy application services using Docker.
- Automate deployment workflows using Jenkins.
- Provision cloud infrastructure using Terraform.
- Automate server configuration using Ansible.
- Monitor infrastructure and services using Nagios.
- Demonstrate practical implementation of cloud computing and DevOps concepts.

## 👩‍💻 Skills Demonstrated

- Full-Stack Web Development
- Python and FastAPI
- React.js
- Database Management
- REST API Development
- Authentication and Authorization
- Machine Learning Integration
- Docker and Containerization
- CI/CD Automation
- AWS Cloud Computing
- Infrastructure as Code
- Configuration Management
- Linux Server Administration
- Infrastructure Monitoring

## 📌 Future Enhancements

- Advanced sales forecasting.
- Improved real-time monitoring and alerting.
- Enhanced cloud deployment automation.
- Additional AI-powered business recommendations.

---

**SmartPOS – Cloud-Based Point of Sale System with Automated Deployment and Monitoring**