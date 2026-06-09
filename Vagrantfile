Vagrant.configure("2") do |config|
  config.vm.box = "ubuntu/jammy64"
  config.vm.box_version = "20241002.0.0"
  config.vm.provider "virtualbox" do |vb|
    vb.name   = "devops-ubuntu"
    vb.memory = "4096"   # 4 GB RAM
    vb.cpus   = "2"
    vb.gui    = false     # headless — no VirtualBox window
  config.vm.network "forwarded_port", guest: 5000, host: 5000
  config.vm.network "forwarded_port", guest: 8080, host: 8080
end
 config.vm.provision "shell", path: "provision.sh"
 config.vm.synced_folder ".", "/home/vagrant/devops-project",
    owner: "vagrant", group: "vagrant"
end