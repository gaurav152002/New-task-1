cat << 'EOF' > README.md
# 🚀 DevOps Monitoring Stack (Terraform + Ansible + Docker Swarm)

## 📌 Project Overview

This project provisions AWS infrastructure using Terraform and configures a full monitoring stack using Ansible and Docker Swarm.

The stack includes:

- EC2 Instance (AWS)
- Docker Swarm
- Nginx
- MySQL
- PostgreSQL
- Prometheus
- Grafana
- Node Exporter
- MySQL Exporter
- PostgreSQL Exporter

This setup demonstrates Infrastructure as Code, configuration management, container orchestration, and monitoring.

---

## 🏗 Architecture Flow

Terraform → AWS Infrastructure  
Ansible → Server Configuration  
Docker Swarm → Container Orchestration  
Prometheus → Metrics Collection  
Grafana → Visualization  

---

## 🛠 Tech Stack

Terraform – Infrastructure provisioning  
Ansible – Configuration management  
Docker Swarm – Container orchestration  
Prometheus – Metrics scraping  
Grafana – Visualization  
Node Exporter – System metrics  
MySQL Exporter – MySQL metrics  
Postgres Exporter – PostgreSQL metrics  

---

# ⚙ Infrastructure Setup (Terraform)

Directory:
terraform/

Initialize:

terraform init

Plan:

terraform plan -var-file=dev.tfvars

Apply:

terraform apply -var-file=dev.tfvars

After apply, note the output:

server_ip = "X.X.X.X"

---

# ⚙ Configuration Setup (Ansible)

Directory:
ansible/

Structure:

ansible/
├── inventory.ini
├── site.yml
└── roles/
    ├── common/
    └── stack/

Run playbook:

ansible-playbook -i inventory.ini site.yml

This will:

- Install Docker
- Initialize Docker Swarm
- Deploy application stack
- Configure Prometheus
- Configure exporters
- Deploy Grafana

---

# 🐳 Docker Services Deployed

- nginx
- mysql
- postgres
- prometheus
- grafana
- node-exporter
- mysql-exporter
- postgres-exporter

Check services:

docker service ls

---

# 📊 Monitoring Access

Prometheus:

http://<EC2_PUBLIC_IP>:9090

Check targets:
Status → Targets

All exporters should show UP.

Grafana:

http://<EC2_PUBLIC_IP>:3000

Default login:
Username: admin
Password: admin

---

# 📥 Imported Dashboards

Node Exporter Full – ID 1860  
MySQL Dashboard – ID 7362  
PostgreSQL Dashboard – ID 9628  

---

# 🔧 MySQL Exporter Configuration (v0.18+)

Uses .my.cnf instead of DATA_SOURCE_NAME:

[client]
user=root
password=rootpassword
host=prod_mysql

---

# 🌐 Ports Used

Nginx – 80  
Grafana – 3000  
Prometheus – 9090  

---

# 🧪 Useful Commands

Check services:

docker service ls

Check logs:

docker service logs prod_mysql-exporter

Force restart Prometheus:

docker service update --force prod_prometheus

---

# 🧠 Key Learning Outcomes

- Infrastructure as Code
- Configuration management
- Docker Swarm networking
- Prometheus label debugging
- Grafana dashboard integration
- Exporter troubleshooting
- Production-style monitoring setup

---

# 🚀 Future Improvements

- Add Alertmanager
- Add Slack notifications
- Add persistent Prometheus storage
- Add HTTPS with reverse proxy
- Convert to Kubernetes
- Add CI/CD pipeline