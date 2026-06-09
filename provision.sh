set -e
export DEBIAN_FRONTEND=noninteractive

## System update
apt-get update -y
apt-get install -y curl unzip git jq wget gnupg \
  lsb-release ca-certificates apt-transport-https \
  software-properties-common python3 python3-pip

## Docker
curl -fsSL https://download.docker.com/linux/ubuntu/gpg | \
  gpg --dearmor -o /usr/share/keyrings/docker.gpg

echo "deb [arch=amd64 signed-by=/usr/share/keyrings/docker.gpg] \
  https://download.docker.com/linux/ubuntu $(lsb_release -cs) stable" | \
  tee /etc/apt/sources.list.d/docker.list

apt-get update -y
apt-get install -y docker-ce docker-ce-cli containerd.io
usermod -aG docker vagrant
systemctl enable --now docker

## Terraform
wget -O- https://apt.releases.hashicorp.com/gpg | \
  gpg --dearmor -o /usr/share/keyrings/hashicorp.gpg

echo "deb [signed-by=/usr/share/keyrings/hashicorp.gpg] \
  https://apt.releases.hashicorp.com $(lsb_release -cs) main" | \
  tee /etc/apt/sources.list.d/hashicorp.list

apt-get update -y && apt-get install -y terraform

## AWS CLI v2
curl -fsSL https://awscli.amazonaws.com/awscli-exe-linux-x86_64.zip \
  -o /tmp/awscliv2.zip
unzip -q /tmp/awscliv2.zip -d /tmp
/tmp/aws/install
rm -rf /tmp/awscliv2.zip /tmp/aws

## kubectl
KUBE_VER=$(curl -Ls https://dl.k8s.io/release/stable.txt)
curl -fsSLO \
  "https://dl.k8s.io/release/${KUBE_VER}/bin/linux/amd64/kubectl"
install -o root -g root -m 0755 kubectl /usr/local/bin/kubectl
rm kubectl

## Helm
curl https://raw.githubusercontent.com/helm/helm/main/scripts/get-helm-3 \
  | bash

## eksctl
curl -fsSL \
  "https://github.com/eksctl-io/eksctl/releases/latest/download/eksctl_Linux_amd64.tar.gz" \
  | tar -xz -C /usr/local/bin

echo "=== Provisioning complete ==="