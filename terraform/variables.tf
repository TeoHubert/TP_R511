variable "vm_web_ip" {
  description = "IP de la VM WEB"
  type        = string
  default     = "192.168.56.110"
}

variable "vm_app_ip" {
  description = "IP de la VM APP"
  type        = string
  default     = "192.168.56.120"
}

variable "vm_k8s_ip" {
  description = "IP de la VM K3S"
  type        = string
  default     = "192.168.56.130"
}

variable "ssh_user" {
  description = "Utilisateur SSH"
  default     = "vagrant"
}