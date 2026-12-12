variable "pm_api_token_id" {
  description = "API token ID de Proxmox, formato usuario@realm!nombre-token"
  type        = string
}

variable "pm_api_token_secret" {
  description = "Secret del API token de Proxmox"
  type        = string
  sensitive   = true
}

variable "node_name" {
  description = "Nodo de Proxmox donde viven las VMs"
  type        = string
  default     = "pve1"
}
