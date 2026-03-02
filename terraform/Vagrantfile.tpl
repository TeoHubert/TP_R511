# -*- mode: ruby -*-
# vi: set ft=ruby :

Vagrant.configure("2") do |config|
  config.vm.box = "debian/bookworm64"

  config.vm.provision "shell", inline: <<-SHELL
    apt-get update
    apt-get install -y python3 python3-pip
  SHELL

  # --- VM 1 : Serveur Web ---
  config.vm.define "vm-web" do |web|
    web.vm.hostname = "vm-web"
    web.vm.network "private_network", ip: "${web_ip}"
    web.vm.provider "virtualbox" do |vb|
      vb.memory = "1024"
      vb.cpus = 1
    end
  end

  # --- VM 2 : Application API ---
  config.vm.define "vm-app" do |app|
    app.vm.hostname = "vm-app"
    app.vm.network "private_network", ip: "${app_ip}"
    app.vm.provider "virtualbox" do |vb|
      vb.memory = "1024"
      vb.cpus = 1
    end
  end

  # --- VM 3 : Kubernetes (K3s) ---
  config.vm.define "vm-k8s" do |k8s|
    k8s.vm.hostname = "vm-k8s"
    k8s.vm.network "private_network", ip: "${k8s_ip}"
    # K3s demande un peu plus de ressources
    k8s.vm.provider "virtualbox" do |vb|
      vb.memory = "2048" 
      vb.cpus = 2
    end
  end
end