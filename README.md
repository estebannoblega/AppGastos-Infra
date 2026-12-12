# Infra de appGastos en Proxmox (pve1) vía Terraform

Crea la VM `appgastos` (vm_id 400) en Proxmox, clonada del template 9000 (`tpl-Debian13`), donde después corre Docker Compose con el backend, la base de datos y el frontend.

## Uso

1. `cp terraform.tfvars.example terraform.tfvars` y completar con el token real de Proxmox (no se commitea, está en `.gitignore`).
2. `terraform init && terraform plan && terraform apply` — crea la VM 400, 2 vCPU / 2GB RAM / 20GB disco, con IP por DHCP.
3. Una vez arriba, entrar por SSH/consola e instalar Docker + Docker Compose, clonar el repo y levantar los servicios de `../App` (ver README de la raíz del proyecto).

## Convención de numeración (homelab)

- Templates en la serie 9000 (9000 = `tpl-Debian13`, 9001 = Kali).
- VMs reales de a centenas: 300 = Kali, **400 = appGastos**.
