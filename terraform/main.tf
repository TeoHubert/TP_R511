terraform {
  required_providers {
    local = {
      source  = "hashicorp/local"
      version = "~> 2.0"
    }
  }
}

resource "local_file" "ansible_hosts" {
  content = templatefile("hosts.tpl", {
    web_ip = var.vm_web_ip
    app_ip = var.vm_app_ip
    k8s_ip = var.vm_k8s_ip
    user   = var.ssh_user
  })
  filename = "../ansible/hosts.ini"
}

resource "local_file" "vagrantfile_instructions" {
  content = templatefile("Vagrantfile.tpl", {
    web_ip = var.vm_web_ip
    app_ip = var.vm_app_ip
    k8s_ip = var.vm_k8s_ip
    user   = var.ssh_user
  })
  filename = "../Vagrantfile"
}