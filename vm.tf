# VM real de appGastos, clonada del template 9000 (tpl-Debian13).
# Sigue la convención del usuario: VMs de a 100 (100, 200, 300 = Kali, esta es 400).
resource "proxmox_virtual_environment_vm" "appgastos" {
  name      = "appgastos"
  node_name = var.node_name
  vm_id     = 400

  clone {
    vm_id = 9000
    full  = true
  }

  cpu {
    cores = 2
  }

  memory {
    dedicated = 2048
  }

  disk {
    datastore_id = "local-lvm"
    interface    = "scsi0"
    size         = 20
  }

  network_device {
    bridge = "vmbr0"
  }

  initialization {
    ip_config {
      ipv4 {
        address = "dhcp"
      }
    }
  }

  agent {
    enabled = true
  }
}
