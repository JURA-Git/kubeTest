sed -i '/DNS/s/#DNS=/DNS=8.8.8.8 8.8.4.4/' /etc/systemd/resolved.conf
cat >/etc/systemd/resolved.conf.d/dns.conf <<'EOF'
[Resolve]
DNS=8.8.8.8 8.8.4.4
Domains=labs.local
EOF

systemctl restart systemd-resolved
systemctl restart systemd-resolved.service 
apt install iputils-ping -y
systemctl restart chronyd || systemctl restart chrony
apt update
apt install iputils-ping vim chrony -y
vi /etc/chrony/chrony.conf
systemctl restart chrony
timedatectl set-timezone Asia/Seoul
swapoff -a
vi /etc/fstab
echo -e 'root:dkagh1.\nroot:dkagh1.' | chpasswd
echo "ubuntu ALL=(ALL:ALL) NOPASSWD:ALL" | sudo tee /etc/sudoers.d/ubuntu
hostnamectl set-hostname master.labs.local
pwd='dkagh1.' | sudo sed -i -e '$i192.168.108.3 master master.labs.local' -e '$i192.168.108.4 node1 node1.labs.local' -e '$i192.168.108.5 node2 node2.labs.local' -e '$i192.168.108.6 node3 node3.labs.local' /etc/hosts
sed -i -e 's/PasswordAuthentication no/PasswordAuthentication yes/g' -e 's/#PermitRootLogin prohibit-password/PermitRootLogin yes/g' /etc/ssh/sshd_config
systemctl restart sshd
systemctl restart ssh
reboot
clear
kubectl get nodes 
ls
kubectl get nodes
kubectl get pods
kubectl get pods -n kube-system | grep calico
kubectl describe pod calico-node-XXXXX -n kube-system
kubectl get pods -n kube-system | grep calico
kubectl get clusterrolebinding calico-node -o yaml
kubectl run test-pod --image=busybox --restart=Never -it --rm -- sh
kubectl get pod
kubectl get pods
calicoctl node status
calicoctl
kubectl apply -f https://raw.githubusercontent.com/projectcalico/calico/v3.28.0/manifests/tigera-operator.yaml
kubectl wait --for=condition=Available -n tigera-operator deployment/tigera-operator --timeout=180s
wget -q https://raw.githubusercontent.com/projectcalico/calico/v3.28.0/manifests/custom-resources.yaml
sed -i 's#192\.168\.0\.0/16#10.11.0.0/16#' custom-resources.yaml
kubectl apply -f custom-resources.yaml
kubectl -n calico-system get pods
kubectl get nodes
kubectl get pods -n kube-system -o wide
vi /etc/containerd/
vi /etc/containerd/config.toml 
sudo systemctl restart containerd
kubectl get pods -n kube-system -o wide
kubectl get nodes
kubectl get namespace

kubectl get pods namespace
kubectlget pods
kubectl get pods
kubectl get pods 
kubectl get pods
kubectl get pods --all-namespaces
kubectl get pods -n kube-system
kubectl config view --minify | grep namespace:
kubectl get all --all-namespaces
kubectl get pods -n kube-system
kubectl get ns
kubectl get pods --all-namespaces
kubectl get pods
vi nginx-pod.yaml
kubectl apply -f nginx-pod.yaml
kubectl get pods
kubectl config nginx
kubectl logs nginx 
kubectl get pods
ls
mkdir dep
cd dep
l
ls
vi dep-nginx-g1.yaml
kubectl create -f dep-nginx-g1.yaml 
kubectl rollout status deployment/dep-nginx
kubectl rollout status deployment
kubectl rollout status
kubectl rollout status pod
kubectl rollout status deployment 
[200~kubectl get deployments
~
kubectl get deployments
kubectl get pods --show-labels
kubectl set image deployment/dep-nginx nginx=nginx:1.14.2 --record
kubectl get pods --show-labels
kubectl set image deployment/dep-nginx nginx=nginx:1.15 --record
ls
vi dep-nginx-g1.yaml 
kubectl get rs
kubectl describe deployment | grep -i 'image:'
kubectl kubectl rollout history deployment dep-nginx
kubectl rollout history deployment dep-nginx
kubectl --recokubectl set image deployment dep-nginx nginx=nginx:1.16 --record
kubectl set image deployment dep-nginx nginx=nginx:1.16 --recordk
kubectl rollout history deployment 
kubectl rollout history deployment dep-nginx 
kubectl rollout undo deployment dep-nginx --to-revision=2
kubectl set --help
kubectl set resources deployment dep-nginx --help
kubectl set resources deployment dep-nginx --containers nginx --limits=cpu=100m,memory=127Mi
kubectl describe pods | egrep '(cpu|memory)'
kubectl set resources deployment dep-nginx --containers nginx --limits=cpu=100m,memory=127Mi
ls
vi dep-nginx-g1.yaml 
kubectl apply -y dep-nginx-g1.yaml 
kubectl apply -f dep-nginx-g1.yaml 
vi dep-nginx-g1.yaml 
kubectl apply -f dep-nginx-g1.yaml 
root@master:~/dep# kubectl describe pods | egrep '(cpu|memory)'
kubectl describe pods | egrep '(cpu|memory)'
kubectl apply -f dep-nginx-g1.yaml 
kubectl describe pods | egrep '(cpu|memory)'
vi dep-nginx-g1.yaml 
kubectl apply -f dep-nginx-g1.yaml 
vi dep-nginx-g1.yaml 
kubectl describe pods | egrep '(cpu|memory)'
vi dep-nginx-g1.yaml 
kubectl rollout status
history
ls
vi dep-nginx-g1.yaml 
kubectl apply -f dep-nginx-g1.yaml 
ls
vi dep-nginx-g1.yaml 
kubectl apply -f dep-nginx-g1.yaml 
kubectl delete pods --all
kubectl delete deployments.apps --all
ls
cat dep-nginx-g1.yaml 
ls
cd ..
mkdir demS
cd demS/
ls
cd ..
rm -rf demS/
mkdir daemS
cd daemS/
ls
vi dae-nginx-g1.yaml
cat dae-nginx-g1.yaml 
kubectl create -f dae-nginx-g1.yaml 
vi dae-nginx-g1.yaml
kubectl create -f dae-nginx-g1.yaml 
vi dae-nginx-g1.yaml
kubectl edit daemonsets.apps 
kubectl delete pods pod/dae-nginx-7xll6
kubectl delete pods dae-nginx-7xll6
kubectl delete pods dae-nginx
kubectl delete deamonSet dae-nginx
kubectl delete deamonSet
kubectl delete daemonsets
kubectl delete daemonsets.apps dae-nginx 
kubectl create -f dae-nginx-g1.yaml
ls
vi dae-nginx-g1.yaml 
kubectl apply -f dae-nginx-g1.yaml
kubectl rollout history daemonset 
kubectl rollout history daemonset dae-nginx 
vi dae-nginx-g1.yaml 
kubectl apply -f dae-nginx-g1.yaml
kubectl rollout history daemonset dae-nginx 
kubectl rollout undo daemonset dae-nginx --to-revision=1
kubectl rollout history daemonset dae-nginx 
kubectl describe pods | grep -i 'image:'
kubectl set image daemonsets dae-nginx nbinx=nginx:1.15
kubectl set image daemonsets dae-nginx nginx=nginx:1.16 --
kubectl rollout history daemonset dae-nginx 
kubectl annotate deployment dep-nginx kubernetes.io/change-cause="Nginx v1.15 update"
kubectl annotate daemonsets dae-nginx kubernetes.io/change-cause="Nginx v1.15 update"
kubectl rollout history daemonset dae-nginx 
kubectl annotate daemonsets dae-nginx kubernetes.io/change-cause="Nginx v1.16 update"
kubectl rollout history daemonset dae-nginx 
kubectl set image deployment dep-nginx nginx=nginx:1.16
kubectl set image daemonsets dae-nginx nginx=nginx:1.16
kubectl rollout history daemonset dae-nginx 
kubectl annotate daemonsets dae-nginx kubernetes.io/change-cause="Nginx v1.16 update"
kubectl rollout history daemonset dae-nginx 
kubectl set image deployment dep-nginx nginx=nginx:1.17
kubectl set image daemonset dae-nginx nginx=nginx:1.17
kubectl annotate daemonset dae-nginx kubernetes.io/change-cause="Nginx v1.17 upgrade"
kubectl edit daemonset dae-nginx
kubectl rollout history daemonset dae-nginx
kubectl get daemonset dae-nginx -o yaml > dae-nginx.yamlkubectl apply -f dae-nginx.yaml
kubectl rollout history daemonset dae-nginx
kubectl apply -f dae-nginx.yaml
kubectl rollout history daemonset dae-nginx 
kubectl set image daemonset dae-nginx nginx=nginx:1.18
kubectl rollout history daemonset dae-nginx 
kubectl set image daemonset dae-nginx nginx=nginx:1.18
kubectl rollout history daemonset dae-nginx 
kubectl annotate daemonset dae-nginx kubernetes.io/change-cause="Nginx v1.18 upgrade"
kubectl rollout history daemonset dae-nginx 
kubectl annotate daemonset dae-nginx kubernetes.io/change-cause="Nginx v1.19 upgrade"
kubectl set image daemonset dae-nginx nginx=nginx:1.18
kubectl rollout history daemonset dae-nginx 
kubectl annotate daemonset dae-nginx kubernetes.io/change-cause="Nginx v1.18 upgrade"
kubectl set image daemonset dae-nginx nginx=nginx:1.18
kubectl rollout history daemonset dae-nginx 
ls
watch kubectl get pod -o wide
ls
kubectl get pods
kubectl get nods
kubectl get node
ls
clear
ls
kmdir
mkdir sfs
cd sfs/
ls
vi st-nginx-g1.yaml
mkdir /html
cd /html
ls
cd 
cd ..
ls
cd html
cd
ls
cd sfs
ls
vi st-nginx-g1.yaml 
kubectl create -f st-nginx-g1.yaml 
vi st-nginx-g1.yaml
kubectl create -f st-nginx-g1.yaml 
vi st-nginx-g1.yaml
ls
kubectl get pod
clear
kubectl delete -f st-nginx-g
kubectl create -f st-nginx-g1.yaml 
kubectl logs st-nginx-0
kubectl delete -f st-nginx-g1.yaml 
kubectl delete daemonsets dae-nginx 
kubectl create -f st-nginx-g1.yaml 
ls
kubectl logs st-nginx-0
kubectl logs st-nginx-0 nginx 
kubectl get pvc
kubectl get pods -n kube-system
kubectl describe 
kubectl describe pod
showmount -e 192.168.108.3
ssh ubuntu@192.168.108.4
ssh ubuntu@192.168.108.5
ssh ubuntu@192.168.108.6
kubectl describe pod
systemctl status nfs
sudo apt update && sudo apt install -y nfs-common
kubectl delete -f st-nginx-g1.yaml 
kubectl create -f st-nginx-g1.yaml 
kubectl describe pod
showmount -e 192.168.108.3
systemctl status nfs-server
apt install nfs-server -y
systemctl status nfs-server
vi /etc/exports 
showmount

kubectl delete -f st-nginx-g1.yaml 
kubectl create -f st-nginx-g1.yaml 
vi /etc/fstab
vi /etc/exports 
sudo exportfs -ra
sudo systemctl status nfs-server
sudo systemctl restart nfs-server
sudo exportfs -ra
cat /etc/exports
sudo ss -tulpn | grep 2049
telnet 192.168.108.3 2049
ls
vi st-nginx-g1.yaml 
kubectl delete pod st-nginx-1
kubectl delete pod st-nginx-0
kubectl scale statefulset st-nginx --replicas=4
kubectl scale statefulset st-nginx --replicas=2
kubectl scale statefulset st-nginx --replicas=4
ls
vi st-nginx-g1.yaml 
cat st-nginx-g1.yaml 
vi /etc/exports 
ls
vi /etc/fstab 
mount
mount |grep html
ls
kubectl delete st-nginx
kubectl delete st-nginx-0
kubectl delete st-nginx
kubectl get statefulset st-nginx -o yaml
kubectl get pod st-nginx-0 -o
kubectl get pod st-nginx-0 -o yaml
kubectl get pod st-nginx-0 -o jsonpath="{.metadata.ownerReferences[*].kind}"
kubectl get statefulset st-nginx -o yaml
kubectl get statefulset st-nginx -o yaml=meta
kubectl get statefulset st-nginx -o yaml
kubectl get pod st-nginx-0 --show-labels
kubectl get pod st-nginx-0 -o jsonpath="{.metadata.ownerReferences[0].kind} {.metadata.ownerReferences[0].name}"
kubectl get pod st-nginx-0 -o yaml | yq e '.metadata.ownerReferences[] | {workload_kind: .kind, workload_name: .name}' -
kubectl get pod st-nginx-0 -o yaml | yq e '.metadata.ownerReferences[] | {workload_kind: .kind, workload_name: .name}'
apt install -y yq
yq e '.kind' st-nginx-g1.yaml 
yq '.kind' st-nginx-g1.yaml 
kubectl get pod st-nginx-0 -o yaml | yq e '.metadata.ownerReferences[] | {workload_kind: .kind, workload_name: .name}' -
kubectl get pod st-nginx-0 -o yaml | yq e '.metadata.ownerReferences[] | {workload_kind: .kind, workload_name: .name}'
kubectl get pod st-nginx-0 -o yaml | yq '.metadata.ownerReferences[] | {workload_kind: .kind, workload_name: .name}'
vi blue.yaml
ls
mv blue.yaml 
mv blue.yaml ..
cd ..
ls
mkdir update
mv blue.yaml  update/
cd update/
ls
vi green.yaml
vi blue-green.yaml
rm
kubectl delete statefulsets st-nginx 
ls
cat green.yaml 
cat blue.yaml 
cat green.yaml 
kubectl apply -f blue.yaml
ls
vi blue
vi blue.yaml 
kubectl apply -f blue.yaml
kubectl delete -f blue.yaml
vi blue.yaml 
kubectl apply -f blue.yaml
vi blue.yaml 
kubectl apply -f blue.yaml
kubectl delete -f blue.yaml
kubectl apply -f blue.yaml
ls
vi green.yaml 
kubectl describe services test-service
kubectl apply -f green.yaml
kubectl patch service test-service --patch-file blue-green.yaml
cat blue-green.yaml 
kubectl describe services test-service | egrep -i 'selector'
ls
vi blue-green.yaml 
kubectl patch service test-service --patch-file blue-green.yaml
kubectl describe services test-service | egrep -i 'selector'
vi blue-green.yaml 
kubectl patch service test-service --patch-file blue-green.yaml
ls
vi cat blue-green.yaml 
vi blue-green.yaml 
cat blue-green.yaml 
ls
cat blue.yaml 
ls
cat green.yaml 
kubectl describe 
kubectl describe services test-service
kubectl describe deployments test-deployment-blue 
kubectl describe deployments test-deployment-green 
kubectl describe deployments test-deployment-blue 
kubectl get svc
kubectl get svc test-service -o yaml
ls
cd ..
ls
cd update
ls
watch kubectl get pod,service -o wide
for i in {1..10}; do curl 10.99.0.1; done
watch kubectl get pod,svc -o wide
for i in {1..10}; do curl 10.99.0.1; done
tcpdump -i ens33 tcp port 30000
for i in {1..3}; do curl node$i.labs.local:30000; done
watch kubectl get pod,svc -o wide
watch kubectl get pod,svc,namespace -o wide
watch kubectl get pod,svc,namespace,IPAddressPool,ConfigMap  -o wide
watch kubectl get pod,svc,namespace,IPAddressPool,L2Advertisement  -o wide
ls
mkdir canary
cd canary/
ls
vi apiVersion: apps/v1
ls
vi nginx-deployment.yaml
kubectl delete deployments test-deployment-blue 
kubectl delete deployments test-deployment-green 
ls
kubectl apply -f nginx-deployment.yaml 
vi nginx-deployment.yaml 
kubectl apply -f nginx-deployment.yaml 
vi nginx-deployment.yaml 
vi nginx-canary-deployment.yaml
kubectl apply -f nginx-canary-deployment.yaml
kubectl apply -f nginx-canary-deployment.yaml 
vi nginx-canary-deployment.yaml 
kubectl apply -f nginx-canary-deployment.yaml 
vi nginx-canary-deployment.yaml 
kubectl apply -f nginx-canary-deployment.yaml 
kubectl get pods -l app=nginx -l version=canary
kubectl logs nginx-canary-deployment-b78c8dd85-d5bmd
ls
vi nginx-deployment.yaml 
kubectl apply -f nginx-deployment.yaml
kubectl delete -f nginx-canary-deployment.yaml
ls
at nginx-deployment.yaml 
cat nginx-deployment.yaml 
cat nginx-cana
cat nginx-canary-deployment.yaml 
kubectl get pods -l app=nginx -l version=canary
kubectl get pods -l version=canary
kubectl get pods version=canary
kubectl get deployments nginx-deployment version=canary
kubectl get pods nginx-deployment-7fb6fc4dd4-948pw -o
kubectl get pods nginx-deployment-7fb6fc4dd4-948pw -o yaml
kubectl delete ReplicaSet nginx-deployment
kubectl delete replicasets nginx-deployment
kubectl delete replicasets nginx-deployment-7fb6fc4dd4
kubectl delete deployments nginx-deployment 
ls
cd ..
ls
mkdir service
vi service-nginx.yaml
kubectl get ep my-nginx
kubectl apply -f service-nginx.yaml
kubectl get svc
kubectl delete my-nginx
kubectl delete svc my-nginx
kubectl delete svc test-service 
kubectl delete my-nginx
kubectl apply -f service-nginx.yaml
kubectl get svc
kubectl get services kube-dns --namespace=kube-system
kubectl run curl --image=radial/busyboxplus:curl -i --tty
ls
mkdir -p service/networking
ls
cd service/
ls
vi run-my-nginx
vi run-my-nginx.yaml
ls
kubectl apply -f run-my-nginx.yaml 
vi run-my-nginx.yaml 
kubectl apply -f run-my-nginx.yaml 
vi run-my-nginx.yaml 
kubectl apply -f run-my-nginx.yaml 
vi run-my-nginx.yaml 
kubectl apply -f run-my-nginx.yaml 
kubectl get pods -l run=my-nginx -o custom-columns=POD_IP:.status.podIPs
ls
vi dep-nginx.yaml
vi svc-nginx.yaml
kubectl create -f dep-nginx.yaml
vi dep-nginx.yaml 
kubectl create -f dep-nginx.yaml
vi dep-nginx.yaml 
kubectl create -f dep-nginx.yaml
vi dep-nginx.yaml 

vi ser

kubectl create -f svc-nginx.yaml 
vi svc-nginx.yaml 
ls
vi dep-nginx.yaml 
vi svc-nginx.yaml 
kubectl create -f svc-nginx.yaml 
vi svc-nginx.yaml 
kubectl create -f svc-nginx.yaml 
vi svc-nginx.yaml 
kubectl get nodes 
kubectl get service
kubectl describe svc ser-nginx 
tcpdump -i ens33 tcp dst port 80
kubectl delete svc clusterip-service
ls
mkdir clusterIP
mkdir nodePort
mv dep-nginx.yaml  clusterIP/
mv run-my-nginx.yaml  clusterIP/
mv svc-nginx.yaml  clusterIP/
ls
rm networking/
rm -rf networking/
ls
cd clusterIP/
ls
cd ..
sl
ls
cd clusterIP/
ls
kubectl delete --all
kubectl delete deployments --all
ls
cd ..
ls
cd nodePort/
ls
vi dep-nginx.yaml
ls
vi service-nodeport.yaml
cat dep-nginx.yaml
cat service-nodeport.yaml
kubectl create -f dep-nginx.yaml 
vi dep-nginx.yaml
kubectl create -f dep-nginx.yaml 
vi dep-nginx.yaml
kubectl create -f dep-nginx.yaml 
vi dep-nginx.yaml
kubectl create -f dep-nginx.yaml 
kubectl create -f service-nodeport.yaml
vi service-nodeport.yaml
kubectl create -f service-nodeport.yaml
kubectl delete service my-nginx 
kubectl delete service ser-nginx 
kubectl create -f service-nodeport.yaml
lid: spec.clusterIPs: Invalid value: []string{"10.99.0.1"}: failed to allocate IP 10.99.
curl 10.99.0.1
kubectl get services nodeport-service
kubectl get services service-nodeport 
kubectl describe services nodeport-service
kubectl describe services service-nodeport tcpdump -i ens33 tcp port 30000

tcpdump -i ens33 tcp dst port 80
tcpdump -i ens33 tcp port 30000
ls
cat dep-nginx.yaml 
ls
cat service-nodeport.yaml 
ls
kubectl delete -f dep-nginx.yaml 
kubectl delete -f service-nodeport.yaml.yaml 
kubectl delete -f service-nodeport.yaml
kubectl get configmap kube-proxy -n kube-system -o yaml | grep strictARP
kubectl get configmap kube-proxy -n kube-system -o yaml
kubectl get  -n kube-system -o yaml
kubectl get configmaps kube-system -n kube-system -o yaml
kubectl get configmap kube-proxy -n kube-system -o yaml | grep strictARP
kubectl get configmap kube-proxy -n kube-system -o yaml | sed -e "s/strictARP:
false/strictARP: true/" | kubectl apply -f - -n kube-system
kubectl get configmap kube-proxy -n kube-system -o yaml | grep strictARP
kubectl get configmap kube-proxy -n kube-system -o yaml | sed -e "s/strictARP:
false/strictARP: true/" | kubectl apply -f - -n kube-system
kubectl get configmap kube-proxy -n kube-system -o yaml | sed -e "s/strictARP: false/strictARP: true/" | kubectl apply -f - -n kube-system
kubectl get configmap kube-proxy -n kube-system -o yaml | sed -e "s/strictARP:
false/strictARP: true/" | kubectl apply -f - -n kube-system
kubectl get configmap kube-proxy -n kube-system -o yaml | grep strictARP
ls
cd
ls
mkdir metal
ls
cd metal/
l
ls
vi namespace
vi namespace.yaml
ls
kubectle create -f  namespace.yaml 
kubectl create -f namespace.yaml
vi namespace.yaml
kubectl create -f namespace.yaml
kubectl get namespaces 
ls
cat namespace.yaml 
kubectl apply https://raw.githubusercontent.com/metallb/metallb/v0.15/config/manifests/metallb-native.yaml
kubectl apply -f https://raw.githubusercontent.com/metallb/metallb/v0.15/config/manifests/metallb-native.yaml
ls
cat namespace.yaml 
kubectl apply -f https://raw.githubusercontent.com/metallb/metallb/v0.12.0/manifests/metallb.yaml
kubectl delete -f https://raw.githubusercontent.com/metallb/metallb/v0.12.0/manifests/metallb.yaml
kubectl get pod -n metallb-system
kubectl apply -f
https://raw.githubusercontent.com/metallb/metallb/v0.15/config/manifests/metallb-native.ya
ml
kubectl get pod -n metallb-system
kubectl get pod --n metallb-system
kubectl get pod --namespace metallb-system
ls
vi metallb_ippool.yaml
vi metallb_config.yaml
ls
vi metallb_config.yaml 
kubectl apply -f metallb_ippool.yaml
vi metallb_ippool.yaml 
cat metallb_ippool.yaml 
cat metallb_config.yaml 
vi metallb_ippool.yaml 
ls
vi metallb_config.yaml 
ip add
vi metallb_config.yaml 
ls
cat metallb_ippool.yaml 
ls
cat metallb_config.yaml 
[200~kubectl apply -f metallb_ippool.yaml~
kubectl apply -f metallb_ippool.yaml~
kubectl apply -f metallb_ippool.yaml
kubectl apply -f metallb_config.yaml
kubectl get nodes --show-labels
rn
kubectl get pods -n metallb-system -o wide
kubectl logs -n metallb-system deployment/webhook-controller
kubectl apply -f https://raw.githubusercontent.com/metallb/metallb/v0.15.2/config/manifests/metallb-native.yaml
kubectl logs -n metallb-system deployment/webhook-controller
kubectl apply -f metallb_ippool.yaml
kubectl apply -f metallb_ippool.yaml 
kubectl get svc -n metallb-system
kubectl get pods -n metallb-syste
kubectl get pods -n metallb-system
ls
history
ls
cat metallb_config.yaml 
ls
cat metallb_ippool.yaml 
ls
cat metallb_conif
cat metallb_config.yaml 
history
history | grep -Ei watch
watch kubectl get pod,svc,namespace,IPAddressPool,L2Advertisement  -o wide
watch kubectl get pod,svc,namespace,IPAddressPool,L2Advertisement  -o wide | --namespace
watch kubectl get pod,svc,namespace,IPAddressPool,L2Advertisement  -o wide --namespace metallb-system 
watch kubectl get pod,svc,namespace,IPAddressPool,L2Advertisement  -o wide --namespace {metallb-system}
watch kubectl get pod,svc,namespace,IPAddressPool,L2Advertisement  -o wide --namespace "metallb-system|default"
watch kubectl get pod,svc,namespace,IPAddressPool,L2Advertisement  -o wide --namespace "metallb-system"
watch kubectl get pod,svc,namespace,IPAddressPool,L2Advertisement  -o wide --namespace "default"
watch kubectl get pod,svc,namespace,IPAddressPool,L2Advertisement  -o wide --namespace default
watch kubectl get pod,svc,namespace,IPAddressPool,L2Advertisement  -o wide --namespace default|metallb-sytem
watch kubectl get pod,svc,namespace,IPAddressPool,L2Advertisement  -o wide --namespace default|metallb-system
cd
ls
./watch 
mv watch watchKubeGet
ls
./watchKubeGet 
ls
vi watchKubeGet 
./watchKubeGet 
ls
vi watchKubeGet 
ls
./watchKubeGet 
vi watchKubeGet 
./watchKubeGet 
vi watchKubeGet 
./watchKubeGet 
vi watchKubeGet 
ls
./watchKubeGet 
vi watchKubeGet 
./watchKubeGet 
vi watchKubeGet 
./watchKubeGet 
vi watchKubeGet 
./watchKubeGet 
viwatchKubeGet 
vi watchKubeGet 
./watchKubeGet 
vi watchKubeGet 
./watchKubeGet 
vi watchKubeGet 
./watchKubeGet 
vi watchKubeGet 
./watchKubeGet 
vi watchKubeGet 
./watchKubeGet 
ls
vi watchKubeGet 
./watchKubeGet 
vi watchKubeGet 
./watchKubeGet 
vi watchKubeGet 
./watchKubeGet 
vi watchKubeGet 
./watchKubeGet 
vi watchKubeGet 
./watchKubeGet 
vi watchKubeGet 
./watchKubeGet 
vi watchKubeGet 
ls
./watchKubeGet 
ls
vi ./watchKubeGet 
./watchKubeGet 
kubectl get network
kubectl get caliconodestatuses.
kubectl get caliconodestatuses
kubectl get caliconodestatuses.crd.projectcalico.org 
kubectl get namespaces calico-apiserver 
kubectl get 
kubectl get svc
kubectl get svc,ns
kubectl get svc,ns,nodes
kubectl get svc,ns,pods
kubectl get svc,ns,pods -o wide
kubectl get svc,ns,pods wide
kubectl get svc,ns,pods -o wide
ls
cd metal
ls
mkdir lb
cd lb
kubectl get svc -n metallb-system
cd
ls
vi watch
ls
chmod 700 watch 
ls
./watch
ls
vi watch 
./watch 
cd
ls
cd metal/
ls
cd lb
ls
vi lb.yaml
ls
cd ..
ls
cat metallb_ippool.yaml 
vi metallb_ippool.yaml 
ls
cd lb/
vi lb.yaml
cd ..
ls
kubectl apply -f metallb_ippool.yaml 
cd lb
ls
vi lb.yaml
l
vi lb.yaml 
kubectl get svc -n metatlb-system
kubectl get svc -n metatllb-system
kubectl apply -f lb.yaml l
kubectl apply -f lb.yaml
ls
kubectl get svc -n metatllb-system
ls
kubectl apply -f lb.yaml 
ls
vi lb.yaml 
kubectl apply -f lb.yaml 
kubectl get svc -n metatllb-system
kubectl get svc -n metallb-system
ls
vi dep-nginx.yaml
vi dep-nginx.yaml 
ls
kubectl apply 0f dep-nginx.yaml 
kubectl apply -f dep-nginx.yaml 
vi dep-nginx.yaml 
kubectl apply -f dep-nginx.yaml 
vi dep-nginx.yaml 
kubectl apply -f dep-nginx.yaml 
ls
cat dep-nginx.yaml 
ls
vi dep-nginx.yaml 
ls
kubectl delete -f dep-nginx.yaml 
kubectl apply -f dep-nginx.yaml 
ls
cat dep-nginx.yaml 
kubectl describe pod dep-nginx-f645f96d-bpq85 -n metallb-system 
kubectl get clusterinformations.crd.projectcalico.org
ssh ubuntu@192.168.108.4
ping 192.168.108.4
ping 192.168.108.6
ping 192.168.108.4
ping 192.168.108.5
ping 192.168.108.4
ssh ubuntu@192.168.108.4
ssh ubuntu@192.168.108.5
arp -a | grep 192.168.108.
arp -a | grep 192.168.108.4
arp -a | grep 192.168.108.3
ip neigh show
ping 192.168.108.4
nmap -p 22,443,6443 192.168.108.4
sudo iptables -L -v -n
ping -c 3 192.168.108.6
ping -c 3 192.168.108.4
ping -c 3 192.168.108.5
ping -c 3 192.168.108.6
ping -c 3 192.168.108.4
arp -e
apt install arp -y
apt install net-tools -y
arp --help
arp -e
ping node2

arp -d node2
arp -d node3
arp -d node1
arp -e
arp -d node1
arp -d node2
arp -e
arp -d node2 00:0c:29:8a:46:94
arp -d  00:0c:29:8a:46:94
arp -e
ping 192.168.108.4
ping 192.168.108.5
ping 192.168.108.6
arp -e
kubectl --version
kubeadm --version
kubeadm -v
kubectl --help
kubectl version 
ls
cd
ls
mkdir ingress-nginx
cd ingress-nginx/
wget https://raw.githubusercontent.com/kubernetes/ingress-nginx/controller-v1.13.1/deploy/static/provider/baremetal/deploy.yaml
ls
cat deploy.yaml 
ls
vi deploy.yaml 
ls
kubectl apply -f deploy.yaml 
kubectl get namespace
5. kubectl get pods -n ingress-nginx
kubectl get pods -n ingress-nginx
ls
vi ingress-pod-service-edit.yaml
vi ingress-ingress-edit.yaml
kubectl apply -f ingress-pod-service-edit.yaml 
kubectl delete -f ingress-pod-service-edit.yaml 
vi ingress-ingress-edit.yaml
kubectl apply -f ingress-pod-service-edit.yaml 
ls
vi ingress-pod-service-edit.yaml 
ls
vi ingress-pod-service-edit.yaml 
ls
vi ingress-ingress-edit.yaml 
ls
kubectl apply -f ingress-ingress-edit.yaml 
vi ingress-ingress-edit.yaml 
kubectl apply -f ingress-ingress-edit.yaml 
kubectl version --short
kubectl version
vi ingress-ingress-edit.yaml 
kubectl version
kubectl apply -f ingress-ingress-edit.yaml 
cat ingress-ingress-edit.yaml 
cd
ls
cd ingress-nginx/
ls
vi ingress-ingress-edit.yaml 
mkdir {main,shopping,order,customer}
ls
cd main/
touch index.html
ls
vi index.html 
l
ls
cat index.html 
ls
cd 
ls
cd ingress-nginx/
ls
rm -rf {main,order,shpping,customer}
ls
rm -rf {main,order,shopping,customer}
ls
cd
mkdir ~/{main,shopping,order,customer}
ls
cat<<EOF>index.html
<html>
<head>
<title>Main Page</title>
</head>
<body>
<p><h1> This page name is the main</h1><br>
<a href="http://192.168.108.3:30080/order/">order</a><br>
<a href="http://192.168.108.3:30080/shopping/">shopping</a><br>
<a href="http://192.168.108.3:30080/customer/">customer</a><br>
<a href="http://192.168.108.3:30080/">HOME</a>
</body>
</html>
EOF

cat<<EOF>index.html
<html>
<head>
<title>Main Page</title>
</head>
<body>
<p><h1> This page name is the main</h1><br>
<a href="http://192.168.108.4:30080/order/">order</a><br>
<a href="http://192.168.108.4:30080/shopping/">shopping</a><br>
<a href="http://192.168.108.4:30080/customer/">customer</a><br>
<a href="http://192.168.108.4:30080/">HOME</a>
</body>
</html>
EOF

ls
rm index.html 
cd main/
cat<<EOF>index.html
<html>
<head>
<title>Main Page</title>
</head>
<body>
<p><h1> This page name is the main</h1><br>
<a href="http://192.168.108.4:30080/order/">order</a><br>
<a href="http://192.168.108.4:30080/shopping/">shopping</a><br>
<a href="http://192.168.108.4:30080/customer/">customer</a><br>
<a href="http://192.168.108.4:30080/">HOME</a>
</body>
</html>
EOF

kubectl cp ~/main/index.html for i in {1..3..1};do curl node$i:30080/;done

for i in {1..3..1};do curl node$i:30080/;done
for i in {1..3..1};do echo $i/;done
for i in {1..3..1};do curl master$i:30080/;done
for i in {1..3..1};do curl master:30080/;done
ls
cat index.html 
cd ~/main
cat<<EOF>index.html
<html>
<head>
<title>Main Page</title>
</head>
<body>
<p><h1> This page name is the main</h1><br>
<a href="http://192.168.108.4:30080/order/">order</a><br>
<a href="http://192.168.108.4:30080/shopping/">shopping</a><br>
<a href="http://192.168.108.4:30080/customer/">customer</a><br>
<a href="http://192.168.108.4:30080/">HOME</a>
</body>
</html>
EOF

cd ~/shopping
cat<<EOF>index.html
<html>
<head>
<title>Shopping Page</title>
</head>
<body>
<p><h1> This page name is the shopping</h1><br>
<a href="http://192.168.108.4:30080/order/">order</a><br>
<a href="http://192.168.108.4:30080/customer/">customer</a><br>
<a href="http://192.168.108.4:30080/">HOME</a>
</body>
</html>
EOF

cd ~/customer
cat<<EOF>index.html
<html>
<head>
<title>Customer Page</title>
</head>
<body>
<p><h1> This page name is the customer</h1><br>
<a href="http://192.168.108.4:30080/order/">order</a><br>
<a href="http://192.168.108.4:30080/shopping/">shopping</a><br>
<a href="http://192.168.108.4:30080/">HOME</a>
</body>
</html>
EOF

cd ~/order
cat<<EOF>index.html
<html>
<head>
<title>Order Page</title>
</head>
<body>
<p><h1> This page name is the order</h1><br>
<a href="http://192.168.108.4:30080/shopping/">shopping</a><br>
<a href="http://192.168.108.4:30080/customer/">customer</a><br>
<a href="http://192.168.108.4:30080/">HOME</a>
</body>
</html>
EOF

ls
cat index.html 
kubectl cp ~/main/index.html ingress-nginx/pod-main:/usr/share/nginx/html/index.html
kubectl cp ~/main/index.html default/pod-main:/usr/share/nginx/html/index.htmlkubectl exec pod-main -- cat /usr/share/nginx/html/index.html
kubectl exec pod-main -- cat /usr/share/nginx/html/index.html
kubectl cp ~/shopping/ default/pod-shopping:/usr/share/nginx/html/
kubectl cp ~/customer/ default/pod-customer:/usr/share/nginx/html/
kubectl cp ~/order/ default/pod-order:/usr/share/nginx/html/
for i in {1..3..1};do curl node$i:30080/;done
curl node1
curl node1:80
curl node1:30080
kubectl get endpoints svc-main
kubectl get endpoints svc-shopping
kubectl get endpoints svc-order
kubectl get endpoints svc-customer
kubectl get ingress -n ingress-nginx
kubectl describe ingress service-lb -n ingress-nginx
ls
cd
ls
cd ingress-nginx/
ls
cat deploy.yaml 
ls
vi ingress-ingress-edit.yaml 
vi ingress-pod-service-edit.yaml 
ls
pod delete ingress-pod-service-edit.yaml 
pod delete -f ingress-pod-service-edit.yaml 
kubectl delete -f ingress-pod-service-edit.yaml 
kubectl delete -f ingress-ingress-edit.yaml 
ls
vi ingress-pod-service-edit.yaml 
kubectl apply -f ingress-ingress-edit.yaml 
kubectl apply -f ingress-pod-service-edit.yaml
ls
vi ingress-
ls
vi ingress-pod-service-edit.yaml 
ls
cat ingress-pod-service-edit.yaml 
ls
cat ingress-ingress-edit.yaml 
ls
kubectl delete -f ingress-pod-service-edit.yaml 
kubectl delete pod pod-customer 
kubectl delete pod pod-main
kubectl delete pod pod-order 
kubectl delete pod pod-shopping 
kubectl apply -f ingress-ingress-edit.yaml 
ls
kubectl delete -f ingress-ingress-edit.yaml 
ls
cat deploy.yaml 
ls
kubectl apply -f ingress-ingress-edit.yaml 
vi ingress-ingress-edit.yaml 
kubectl delete service svc-shopping 
kubectl delete service svc-order 
kubectl delete service svc-main 
kubectl delete service svc-main
kubectl delete service svc-customer 
ls
kubectl apply -f ingress-pod-service-edit.yaml 
ls
cat ingress-ingress-edit.yaml 
ls
kubectl apply -f ingress-ingress-edit.yaml 
vi ingress-ingress-edit.yaml 
ls
kubectl get ingress service-lb -n ingress-nginx
kubectl describe ingress service-lb -n ingress-nginx
kubectl get ingress service-lb -n ingress-nginx
kubectl get ingress service-lb
ls
cat ingress-ingress-edit.yaml 
ingress-ingress-edit.yaml 
ls
cd
ls
cd ingress-nginx/
ls
cat ingress-pod-service-edit.yaml 
ls
vi deploy.yaml 
ls
cd
ls
kubectl get ingress service-lb -n ingress-nginx
kubectl get svc service-lb -n ingress-nginx
ls
cd metal/
ls
cat namespace.yaml 
cat metallb_ippool.yaml 
vi metallb_ippool.yaml 
ls
kubectl apply -f metallb_ippool.yaml 
kubectl get ingress -n ingress-nginx
ls
vi metallb_ippool.yaml 
ci metallb_config.yaml 
vii metallb_config.yaml 
vi metallb_config.yaml 
ls
vi namespace.yaml 
cat metallb_ippool.yaml 
kubectl get ingress -n ingress-nginx
kubectl get svc -n ingress-nginx
kubectl delete svc service-lb -n ingress-nginx
kubectl get svc -n ingress-nginx
kubectl describe svc service-lb -n ingress-nginx
kubectl get svc -n ingress-nginx
kubectl delete ingress service-lb -n ingress-nginx
cd
ls
cd ingress-nginx/
ls
kubectl apply -f deploy.yaml 
kubectl get svc -n ingress-nginx
kubectl get ingress -n ingress-nginx
kubectl get ingress
kubectl get ingress -n ingress-nginx
ls
cd
ls
cd metal/
ls
kubectl apply -f metallb_ippool.yaml 
kubectl apply -f namespace.yaml 
kubectl apply -f metallb_ippool.yaml 
kubectl apply -f metallb_config.yaml 
vi metallb_config.yaml 
ls
cd
ls
cd
cd ingress-nginx/
ls
kubectl apply -f deploy.yaml 
ls
vi ingress-ingress-edit.yaml 
ls
kubectl apply -f ingress-pod-service-edit.yaml 
kubectl apply -f ingress-ingress-edit.yaml 
kubectl delete pod load-generator-3
ls
cd hpa/
ls
vi dep-hpa-nginx.yaml 
ls
kubectl delete -f dep-hpa-nginx.yaml 
kubectl apply -f dep-hpa-nginx.yaml 
kubectl run -i --tty load-generator-2 --rm --image=busybox:1.28 --restart=Never -- /bin/sh -c "while sleep 0.01; do wget -q -O- http://192.168.108.4; done" &
kubectl delete pod load-generator-2
kubectl run -i --tty load-generator-1 --rm --image=busybox:1.28 --restart=Never -- /bin/sh -c "while sleep 0.01; do wget -q -O- http://192.168.108.4; done" &
kubectl run -i --tty load-generator-3 --rm --image=busybox:1.28 --restart=Never -- /bin/sh -c "while sleep 0.01; do wget -q -O- http://192.168.108.4; done" &
ls
./watchKubeGet 
vi ./watchKubeGet 
./watchKubeGet 
kubectl get hpa
watch kubectl get hpa -o
witch kubectl get hpa -o wide
watch kubectl get hpa -o wide
ls
./watchKubeGet
./watchKubeGetPod 
kubectl delete pod load-generator-3
ls
ssh ubuntu@192.168.108.4
ls
cp watchKubeGet watchKubeGetPod
vi watchKubeGetPod
ls
./watchKubeGetPod 
vi watchKubeGet
vi watchKubeGetPod 
./watchKubeGetPod 
kubectl delete pod load-generator-2
./watchKubeGetPod 
kubectl get namespaces calico-apiserver 
kubectl get namespaces calico-system 
clear
ls
cd hpa
ls
vi dep-hpa-nginx.yaml 
ls
kubectl apply -f dep-hpa-nginx.yaml 
ls
cat dep-hpa-nginx.yaml 
clear
ls
cat components.yaml 
ls
kubectl delete -f dep-hpa-nginx.yaml 
kubectl delete pod load-generator-0
clear
ls
kubectl describe pod load-generator-0
kubectl get pod -n calico-apiserver 
kubectl exec -it pods load-generator-0 -- /bin/sh
kubectl delete --help
kubectl delete --now pods load-generator-0
ping 192.168.108.4
kubectl get clusterinformation default -o yaml
ls
kubectl get nodes
kubectl get nodes -n calico-apiserver 
kubectl get nodes -n calico-system 
kubectl -n kube-system rollout status  ds/calico-node
kubectl -n kube-system rollout restart ds/calico-node
kubectl -n kube-system rollout restart ds/kube-proxy 
sudo grep token /etc/cni/net.d/calico-kubeconfig
kubectl exec node1 -- sudo grep token /etc/cni/net.d/calico-kubeconfig
sudo grep token /etc/cni/net.d/calico-kubeconfig
ssh ubuntu@192.168.108.4
ls
kubectl get pod web-nginx-7c486898f7-
kubectl get pod web-nginx-7c486898f7-cpscp 
kubectl describe pod web-nginx-7c486898f7-cpscp 
kubectl auth can-i create serviceaccounts/token   --as=system:serviceaccount:kube-system:calico-node --namespace kube-system
kubectl auth can-i get clusterinformations.projectcalico.org   --as=system:serviceaccount:kube-system:calico-node
kubectl rollout restart daemonset calico-node -n kube-system 
kubectl get daemonsets.apps -n kube-system
kubectl get pods
kubectl rollout restart daemonset calico-node -n calico-system 
ls
clear
ls
kubectl rollout restart daemonset calico-node -n calico-system 
ls
clear
ls
kubectl apply -f dep-hpa-nginx.yaml 
kubectl run -i --tty load-generator-0 --rm --image=busybox:1.28 --restart=Never -- /bin/sh -c "while sleep 0.01; do wget -q -O- http://192.168.108.4; done" &
kubectl run -i --tty load-generator-1 --rm --image=busybox:1.28 --restart=Never -- /bin/sh -c "while sleep 0.01; do wget -q -O- http://192.168.108.4; done" &
kubectl run -i --tty load-generator-2 --rm --image=busybox:1.28 --restart=Never -- /bin/sh -c "while sleep 0.01; do wget -q -O- http://192.168.108.4; done" &
kubectl run -i --tty load-generator-3 --rm --image=busybox:1.28 --restart=Never -- /bin/sh -c "while sleep 0.01; do wget -q -O- http://192.168.108.4; done" &
kubectl delete pod load-generator-0
kubectl delete pod load-generator-1
kubectl delete pod load-generator-2
kubectl delete pod load-generator-3
kubectl delete delete -f dep-hpa-nginx.yaml 
ls
kubectl delete -f dep-hpa-nginx.yaml 
ls
vi jobTest.yaml
ls
kubectl apply -f dep-hpa-nginx.yaml 
kubectl apply -f jobTest.yaml 
kubectl delete -f dep-hpa-nginx.yaml 
kubectl delete -f jobTest.yaml 
vi jobTest.yaml 
ls
kubectl apply -f dep-hpa-nginx.yaml 
kubectl apply -f jobTest.yaml
ls
vi dep-hpa-nginx.yaml 
ls
cat jobTest.yaml 
cd
ls
mkdir secret
kubectl create secret --help
kubectl create secret generic my-password \
kubectl create secret generic my-password --from-literal passsword=dkagh1. --dry-run=client -o yaml > secret.yaml
ls
mv secret.yaml secret
cd secret/
ls
cat secret.yaml 
ls
kubectl create secret generic my-password --from-literal passsword=dkagh1. --dry-run=client -o yaml > secret.yamlls
cat secret.yaml
ls
echo "dkag1h." > pw1 ; echo "dkagh2." > pw2
ls
cat pw1 
cat pw2
ls
kubectl create secret generic my-password-2 --from-file pw1 --from-file pw2 --dry-run=client -o yaml >secret-from-file.yaml
ls
history
ls
cat secret.yamlls 
cat secret.yaml
cat secret-from-file.yaml 
kubectl apply -f secret.yaml 
kubectl apply -f secret-from-file.yaml
kubectl get secret
kubectl describe secrets my-password
kubectl describe secrets my-password-2 
ls
mkdir ex
cd ex
ls
vi secret.yaml
ls
echo -n 'root' | base64
ls
ls -al
echo -n 'root' | base64
echo 'root' | base64
echo -n 'root' | base64
echo --help
echo help
echo \help
echo
help
help echo
clear
ls
echo -n 'root'
echo -n 'root||test ' | base64 > secret.yaml
echo -n 'root||test ' | base64 > secret.yamlls
ls
cat secret.yaml
rmf secret.yamlls 
ls
rm secret.yaml
rm secret.yamlls 
echo -n 'root' | base64 > secret.yaml && echo -n 'dkagh1.'|base64 >>secret.yaml
ls
cat secret.yaml 
vi secret.yaml 
cat secret.yaml 
ls
vi reg_secret_env.yaml
ls
cd
ls
cd hpa/
kubectl delete -f dep-hpa-nginx.yaml 
kubectl delete -f jobTest.yaml 
ls
cd
ls
cd secret/
ls
cd ex
ls
kubectl apply -f secret.yaml 
kubectl apply -f reg_secret_env.yaml 
vi reg_secret_env.yaml 
kubectl apply -f reg_secret_env.yaml 
kubectl exec -it web-apl -- bash -c 'echo $DB_USERNAME, $DB_PASSWORD'
kubectl exec web-api -- echo test
kubectl exec web-api -- echo $DB_USERNAME, $DB_PASSWORD
kubectl exec web-api -- echo $DB_USERNAME
kubectl exec web-api -- echo \$DB_USERNAME
ls
cat reg_secret_env.yaml 
kubectl exec web-api -- echo $DB_PASSWORD
ls
kubectl exec web-api -- echo env
kubectl exec web-api -- echo $env
kubectl exec web-api -- sudo echo $env
kubectl exec web-api -- sudo echo $DB_PASSWORD
kubectl exec -it web-apl -- bash -c 'echo $DB_USERNAME, $DB_PASSWORD'
kubectl exec -it web-api -- bash -c 'echo $DB_USERNAME, $DB_PASSWORD'
kubectl exec -it web-api -- echo $DB_USERNAME, $DB_PASSWORD
kubectl exec web-api -- bash -c 'echo $DB_USERNAME, $DB_PASSWORD'
kubectl exec web-api -- env | grep DB_
kubectl exec web-api -- env
kubectl exec web-api -- env | grep DB_USERNAME
kubectl exec web-api -- env | grep DB_USERNAME,DB_PASSWORD
kubectl exec web-api -- env | grep "DB_USERNAME|DB_PASSWORD"
kubectl exec web-api -- env | grep "DB_USERNAME,DB_PASSWORD"
kubectl exec web-api -- env | grep "DB_USERNAME||DB_PASSWORD"
kubectl exec web-api -- env | grep "DB_USERNAME&DB_PASSWORD"
kubectl exec web-api -- env | grep -e "DB_USERNAME|DB_PASSWORD"
kubectl exec web-api -- env | grep -E "DB_USERNAME|DB_PASSWORD"
ls
cat secret.yaml 
ls
cat reg_secret_env.yaml 
kubectl delete pod web-api 
ls
cat secret.yaml 
ls
cat reg_secret_env.yaml 
ls
cd
ls
mkdir affinity
ls
cd affinity/
kubectl get nodes --show-labels 
kubectl label nodes node1.labs.local requiredkey=worknodereqkey
kubectl label nodes node2.labs.local requiredkey=worknodereqkey2
kubectl label nodes node3.labs.local requiredkey=worknodereqkey3
# kubectl get nodes --show-labels | awk '$6 ~ /requiredkey/{print $1}'
kubectl get nodes --show-labels | awk '$6 ~ /requiredkey/{print $1}'
kubectl label nodes node2.labs.local requiredkey=worknodereqkey2-
kubectl label nodes node3.labs.local requiredkey=worknodereqkey3-
kubectl label nodes node1.labs.local requiredkey-
kubectl label nodes node2.labs.local requiredkey-
kubectl label nodes node3.labs.local requiredkey-
kubectl label nodes node1.labs.local requiredkey=worknodereqkey
kubectl label nodes node2.labs.local preferredkey=worknodereqkey2
kubectl label nodes node3.labs.local preferredkey=worknodereqkey3
ls
mkdir required ; cd required
ls
vi pod-required-affinity-1.yaml
ls
kubectl apply -f pod-required-affinity-1.yaml 
vi pod-required-affinity-1.yaml
kubectl apply -f pod-required-affinity-1.yaml 
vi pod-required-affinity-1.yaml
kubectl apply -f pod-required-affinity-1.yaml 
vi pod-required-affinity-1.yaml
kubectl apply -f pod-required-affinity-1.yaml 
kubectl delete -f pod-required-affinity-1.yaml 
ls
cp pod-required-affinity-1.yaml pod-required-affinity-2.yaml 
cp pod-required-affinity-1.yaml pod-required-affinity-3.yaml 
ls
vi pod-required-affinity-2.yaml 
vi pod-required-affinity-3.yaml 
ls
cat pod-required-affinity-1.yaml 
kubectl apply -f *.yaml
kubectl apply -f .
kubectl delete -f .
ls
kubectl apply -f *
kubectl apply -f .
kubectl delete -f .
ls
cat pod-required-affinity-
cat pod-required-affinity-3.yaml 
vi pod-required-affinity-3.yaml 
ls
kubectl apply -f .
kubectl get nodes
kubectl get nodes --label-columns 
kubectl get nodes -o
kubectl get nodes -o yaml 
kubectl get nodes -o yaml |get label
kubectl get nodes -o yaml |grep label
kubectl get nodes --show-labels 
ls
cat pod-required-affinity-1.yaml 
vi pod-required-affinity-1.yaml 
vi pod-required-affinity-2.yaml 
vi pod-required-affinity-3.yaml 
kubectl apply -f .
kubectl apply -f pod-required-affinity-1.yaml
kubectl delete pod nginx-1
kubectl delete pod nginx-2
kubectl delete pod nginx-3
kubectl apply -f .
kubectl delete -f .
ls
vi pod-preferre-affinity.yaml
ls
kubectl apply -f pod-preferre-affinity.yaml 
vi pod-preferre-affinity.yaml
kubectl apply -f pod-preferre-affinity.yaml 
vi pod-preferre-affinity.yaml
kubectl apply -f pod-preferre-affinity.yaml 
cat pod-preferre-affinity.yaml 
ls
vi pod-preferre-affinity.yaml
kubectl apply -f pod-preferre-affinity.yaml 
wq!
ls
kubectl delete pod nginx 
kubectl apply -f pod-preferre-affinity.yaml 
ls
kubectl delete pod nginx 
kubectl apply -f pod-preferre-affinity.yaml 
kubectl delete -f pod-preferre-affinity.yaml 
cat pod-preferre-affinity.yaml 
vi pod-preferre-affinity.yaml 
kubectl delete -f pod-preferre-affinity.yaml 
kubectl apply -f pod-preferre-affinity.yaml 
kubectl delete -f pod-preferre-affinity.yaml 
vi pod-preferre-affinity.yaml 
kubectl delete -f pod-preferre-affinity.yaml 
kubectl apply -f pod-preferre-affinity.yaml 
kubectl delete -f pod-preferre-affinity.yaml 
kubectl apply -f pod-preferre-affinity.yaml 
kubectl delete -f pod-preferre-affinity.yaml 
ls
vi pod-pre-req-node-aff.yaml
kubectl apply -f pod-pre-req-node-aff.yaml 
vi pod-pre-req-node-aff.yaml
kubectl apply -f pod-pre-req-node-aff.yaml 
vi pod-pre-req-node-aff.yaml
kubectl apply -f pod-pre-req-node-aff.yaml 
vi pod-pre-req-node-aff.yaml
kubectl apply -f pod-pre-req-node-aff.yaml 
vi pod-pre-req-node-aff.yaml
kubectl label nodes node3.labs.local requiredkey=worknodereqkey
kubectl delete -f pod-pre-req-node-aff.yaml 
kubectl apply -f pod-pre-req-node-aff.yaml 
ls
cat pod-pre-req-node-aff.yaml 
kubectl get nodes --show-labels 
kubectl get nodes --show-labels | grep re
kubectl get nodes --show-labels
kubectl get nodes --show-labels | awk '$6 ~ /requiredkey/{print $1}'
kubectl get nodes --show-labels | awk '$6 ~ /preferredkey/{print $1}'
kubectl get nodes --show-labels | awk '$6 ~ /requiredkey/{print $1}'
kubectl get nodes --show-labels | awk '$6 ~ /preferredkey/{print $1}'
ls
./watchKubeGet 
./watchKubeGet |more
./watchKubeGet
ls
vi watchKubeGet 
./watchKubeGet 
ls
vi watchKubeGet
./watchKubeGet
kubectl delete pod load-generator-1
./watchKubeGet
ls
clear
ls
cd cd affinity/
ls
cd affinity/
ls
cd required/
ls
kubectl taint nodes node1.labs.local taintskey=value1:NoSchedule
kubectl describe nodes node1.labs.local | egrep -i taints
kubectl get nodes node1.labs.local -o yaml
ls
vi dep-taints.yaml
-f dep-taints.yaml 
kubectl apply -f dep-taints.yaml 
ls
kubectl apply -f dep-taints.yaml 
ls
mv dep-taints.yaml ..
ls
cd ..
ls
mkdir taint
mv dep-taints.yaml taint/
cd taint/
cd ta
ls
cat dep-taints.yaml 
ls
kubectl taint nodes node1.labs.local taintskey=value1:NoSchedule-
ls
cd ..
ls
cd required/
ls
vi pod-nginx-with-label-security.yaml
vi pod-with-pod-affinity.yaml
ls
curl https://baltocdn.com/helm/signing.asc 
ls
helm search repo bitnami
curl https://baltocdn.com/helm/signing.asc | gpg --dearmor | sudo tee /usr/share/keyrings/helm.gpg > /dev/null
sudo apt-get install apt-transport-https --yes
echo "deb [arch=$(dpkg --print-architecture) signed-by=/usr/share/keyrings/helm.gpg] https://baltocdn.com/helm/stable/debian/ all main" | sudo tee /etc/apt/sources.list.d/helm-stable-debian.list
sudo apt-get update
sudo apt-get install helm
helm repo lis
helm repo list
helm repo --help
helm repo list
sudo helm repo list
$ helm search repo bitnami
helm repo list
helm search repo bitnami
helm repo add bitnami https://charts.bitnami.com/bitnami
helm repo add brigade https://brigadecore.github.io/charts
helm repo add stable https://charts.helm.sh/stable
helm repo add incubator https://charts.helm.sh/incubator
helm repo add mysql-operator https://mysql.github.io/mysql-operator/
repo list
helm repo list
helm repo update
helm search repo nginx
helm search repo stable
clear
helm search repo stable
helm search repo bitnami
helm search repo mysql-operator
helm show values bitnami/nginx
helm show values nginx
helm search repo nginx
helm show nalues stable/nginx-ingress
helm show value stable/nginx-ingress
helm show value stable/nginx-ingress 
helm show values stable/nginx-ingress 
sudo helm search repo wordpress
helm install webserver bitnami/nginx --version 26.0.0
helm install webserver bitnami/nginx
helm install xxxxx --help
kubectl get pod
helm list
helm status webserver
helm uninstall webserver
ls
helm install webserver --set service.type=NodePort bitnami/nginx
helm install webserver1 --set service.type=NodePort bitnami/nginx
helm install webserver2 --set service.type=NodePort bitnami/nginx
helm uninstall webserver2 --set service.type=NodePort bitnami/nginx
helm uninstall webserver2  service.type=NodePort bitnami/nginx
helm uninstall webserver2
helm uninstall webserver1-nginx-779779d85-kzkch
helm uninstall webserver2
helm uninstall webserver1
helm uninstall webserver
helm inspect values bitnami/nginx > nginx_value.yaml
ls
mv nginx_value.yaml ~
ls
cd
ls
mkdir helm
ls
mv nginx_value.yaml helm/
ls
cd helm/
ls
cat nginx_value.yaml 
/nodePorts
vi nginx_value.yaml 
ls
helm install webserver -f nginx_value.yaml --help
helm install webserver -f nginx_value.yaml
helm install webserver -f nginx_value.yaml bitnami/nginx
helm uninstall webserver
helm install webserver -f nginx_value.yaml
helm install webserver -f nginx_value.yaml bitnami/nginx
helm uninstall webserver
ls
vi nginx_value.yaml 
helm install webserver -f nginx_value.yaml bitnami/nginx
ls
helm uninstall webserver
ls
helm completion bash > /etc/bash_completion.d/helm
source /etc/bash_completion.d/helm
helm pull bitnami/nginx
ls
file nginx-21.1.23.tgz 
tar zxvf nginx-21.1.23.tgz 
ls
cd nginx/
ls
tree -L 3 .
tree -L 3
apt install tree -y
tree -L 3 
helm create web3tier
ls
tree web3tier/
cat charts/
cat Chart.yaml 
cat web3tier/Chart.yaml
ls
tree web3tier/
cat web3tier/
ls
cd web3tier/
ls
cd templates/
ls
cd tests/
ls
cat test-connection.yaml 
ls
cd ..
ls
cat hpa.yaml 
ls
rm -f ~/web3tier/templates/*.*
ls
rm -f *.*
ls
rm -rf tests/
ls
kubectl create deployment webserver --image nginx:latest --port 80 --dry-run=client -o yaml > deployment.yaml
ls
kubectl create -f deployment.yaml
kubectl expose deployment webserver --port 80 --target-port 80 --type NodePort -o yaml > service.yaml
ls
history 
kubectl delete -f deployment.yaml
kubectl delete svc webserver
helm lint web3tier
ls
cd ..
ls
cd ..
ls
helm lint web3tier
helm install webserver ./web3tier/
helm list
helm uninstall webserver 
clear
helm search repo wordpress
helm pull bitnami/wordpress
ls
tar zxvf wordpress-26.0.0.tgz
cd wordpress
helm show values bitnami/wordpress
helm show readme bitnami/wordpress
history 
helm show values bitnami/wordpress
helm show readme bitnami/wordpress
helm show readme bitnami/wordpress | grep -Ei blogname
helm show readme bitnami/wordpress | grep -Ei storageClass
helm show readme bitnami/wordpress | grep -Ei 'persistence\.size'
helm install wordpress bitnami/wordpress --set wordpressUsername=jura --set wordpressPassword=dkagh1. --set wordpressBlogName="test" --set storageClass=disk0 --set persistence.size=5Gi
helm uninstall wordpress
ls
cd ..
ls
helm pull bitnami/nginx
tar xvfz nginx-21.1.23.tgz 
cd nginx
cp values.yaml my-values.yaml
vi my-values.yaml
helm install nginx -f my-values.yaml
helm install nginx -f my-values.yaml .
helm ls
kubectl get deployments,svc,configmaps
helm get manifest nginx
history 
ls
cd
ls
cd affinity/
ls
cd required/
ls
vi pod-nginx-with-label-security.yaml 
vi pod-with-pod-affinity.yaml 
mkdir podA
mv pod-with-pod-affinity.yaml podA
mv pod-nginx-with-label-security.yaml podA
cd podA
ls
vi pod-nginx-with-label-security.yaml 
ls
cp  pod-nginx-with-label-security.yaml pod-nginx-with-label-security2.yaml 
vi pod-nginx-with-label-security2.yaml 
ls
vi pod-with-pod-affinity.yaml 
ls
cat pod-nginx-with-label-security.yaml 
vi pod-nginx-with-label-security2.yaml 
ls
kubectl get nodes --show-labels 
kubectl get nodes --show-labels preferredkey-
kubectl label nodes node1.labs.local requiredkey=worknodereqkey-
kubectl label nodes node1.labs.local requiredkey-
kubectl label nodes node2.labs.local requiredkey-
kubectl label nodes node3.labs.local requiredkey-
kubectl label nodes node3.labs.local preferredkey-
kubectl label nodes node2.labs.local preferredkey-
kubectl label nodes node1.labs.local preferredkey-
kubectl get nodes --show-labels preferredkey-
kubectl get nodes --show-labels
ls
kubectl apply -f pod-nginx-with-label-security.yaml
kubectl apply -f pod-nginx-with-label-security2.yaml
kube pod-nginx-with-label-security2.yaml
kubectl apply -f pod-nginx-with-label-security2.yaml
kubectl delete -f pod-nginx-with-label-security2.yaml
vi pod-nginx-with-label-security2.yaml
vi pod-nginx-with-label-security.yaml
vi pod-nginx-with-label-security2.yaml
vi pod-nginx-with-label-security.yaml
vi pod-nginx-with-label-security2.yaml
kubectl apply -f pod-nginx-with-label-security2.yaml
kubectl apply -f pod-nginx-with-label-security.yaml
kubectl apply -f pod-nginx-with-label-security2.yaml
vi pod-nginx-with-label-security2.yaml
vi pod-nginx-with-label-security.yaml
kubectl delete nginx-pod
kubectl delete pod nginx-pod
kubectl apply -f pod-nginx-with-label-security.yaml
kubectl apply -f pod-nginx-with-label-security2.yaml
ls
kubectl apply -f pod-with-pod-affinity.yaml
vi pod-with-pod-affinity.yaml 
ls
kubectl apply -f pod-with-pod-affinity.yaml 
vi pod-with-pod-affinity.yaml 
kubectl apply -f pod-with-pod-affinity.yaml 
kubectl delete -f pod-with-pod-affinity.yaml 
kubectl delete -f .
kubectl delete pod --All
kubectl delete pod -All
kubectl delete pod -A
kubectl delete pod --help
kubectl delete pod --all
kubectl delete deployments --all
ls
kubectl apply -f pod-nginx-with-label-security.*
kubectl apply -f pod-nginx-with-label-security2.yaml 
kubectl delete -f pod-nginx-with-label-security2.yaml 
kubectl apply -f pod-nginx-with-label-security2.yaml
kubectl delete -f pod-nginx-with-label-security2.yaml 
kubectl apply -f pod-nginx-with-label-security2.yaml
ls
kubectl apply -f pod-with-pod-affinity.yaml
ls
cat pod-with-pod-affinity.yaml 
ls
cat pod-nginx-with-label-security.yaml 
cat pod-nginx-with-label-security2.yaml 
./watchKubeGetPod 
ls
./watchKubeGet
ls
./watchKubeGetPod 
ls
kubectl get pods -n calico-system 
kubectl get pods -n calico-apiserver 
ls
kubectl pod delete nginx-pod1
kubectl delete pod nginx-pod1
kubectl delete pod nginx-pod
kubectl delete pod nginx-pod2
kubectl delete pod with-pod-affinity 
ls
kubectl get deployment nginx -o wide
ls
vi deploymentDefault.yaml
ls
kubectl apply -f deploymentDefault.yaml 
vi deploymentDefault.yaml
kubectl apply -f deploymentDefault.yaml 
kubectl get deployment nginx -o wide
kubectl get deployment -o wide
kubectl annotate deployment nginx kubernetes.io/change-cause="update image to nginx:1.27"
kubectl annotate deployment dep-nginx kubernetes.io/change-cause="update image to nginx:1.27"
kubectl rollout history deployment nginx
kubectl rollout history deployment dep-nginx
history
kubectl delete -f deploymentDefault.yaml 
sl
ls
mkdir jobCjob
cd jobCjob/
vi nginx-cronjob.yaml
ls
kubectl apply -f nginx-cronjob.yaml 
vi nginx-cronjob.yaml
kubectl apply -f nginx-cronjob.yaml 
vi nginx-cronjob.yaml
ls
cat nginx-cronjob.yaml 
ls
kubectl delete -f nginx-cronjob.yaml 
ls
vi nginx-job.yaml
kubectl apply -f nginx-
kubectl apply -f nginx-job.yaml 
vi nginx-job.yaml
kubectl apply -f nginx-job.yaml 
ls
cp nginx-job.yaml nginx-job2.yaml
vi nginx-job2.yaml 
rm nginx-job2.yaml 
ls
kubectl delete -f nginx-job.yaml 
vi nginx-job.yaml 
kubectl apply -f nginx-job.yaml 
vi nginx-job.yaml 
kubectl apply -f nginx-job.yaml 
kubectl delete -f nginx-job.yaml 
kubectl apply -f nginx-job.yaml 
kubectl delete -f nginx-job.yaml 
ls
cat nginx-job.yaml 
ls
cd
ls
cat service
cat service-nginx.yaml 
ls
cd service/
ls
cd nodePort
ls
cd
ls
cd metal/
ls
cat metallb_ippool.yaml 
cd
ls
cd metal/
ls
cd lb/
ls
cat lb.yaml 
ls
kubectl logs -n metallb-system -l component=webhook
kubectl logs -n metallb-system -l
kubectl logs -n metallb-system
kubectl get pods -n metallb-system
kubectl get svc -n metallb-system
ls
cat lb.yaml 
ls
cat dep-nginx.yaml
ls
./watchKubeGet
ls
./watchKubeGetPod 
curl -vkI https://localhost:8443
kubectl exec -it web-nginx -- sh -lc '
  echo "== listen sockets ==";
  (ss -ltnp 2>/dev/null || netstat -ltnp 2>/dev/null || true) | grep -E ":443\s";
  echo "== nginx listen directives ==";
  nginx -T 2>/dev/null | grep -n "listen 443"
'
kubectl exec -it web-nginx -- sh -lc '
  echo "== listen sockets ==";
  (ss -ltnp 2>/dev/null || netstat -ltnp 2>/dev/null || true) | grep -E ":443\s";
  echo "== nginx listen directives ==";
  nginx -T 2>/dev/null | grep -n "listen 443"
'
kubectl exec -it web-nginx -- sh -lc '
cat >/etc/nginx/conf.d/ssl.conf <<EOF
server {
  listen 443 ssl;
  server_name _;
  ssl_certificate     /etc/cert/tls.crt;
  ssl_certificate_key /etc/cert/tls.key;
  location / { return 200 "ok\n"; }
}
EOF
nginx -t && nginx -s reload
'
# 포트포워딩 터미널이 켜져 있다면 그대로 두고,
curl -vkI https://localhost:8443
# 기대: HTTP/1.1 200 OK 또는 200에 준하는 응답
