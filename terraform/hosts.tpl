[web]
${web_ip} ansible_ssh_private_key_file=../.vagrant/machines/vm-web/virtualbox/private_key

[app]
${app_ip} ansible_ssh_private_key_file=../.vagrant/machines/vm-app/virtualbox/private_key

[k8s]
${k8s_ip} ansible_ssh_private_key_file=../.vagrant/machines/vm-k8s/virtualbox/private_key

[all:vars]
ansible_user=${user}
ansible_connection=ssh