# azurerm_kubernetes_services
🚀A collection of AKS infrastructure and Kubernetes manifests using Terraform for Dev, Pre-Production, and Production environments.
 kubectl get node
# kubectl apply -f .\Nginx-pod.yml  
# kubectl get pod
# kubectl apply -f .\Nginx-pod.yml  
# If u want to add a lebel to add existing pod-
# kubectl label pods <podname> labelname(name=dev)
# kubectl get pods --show-labels
# Now list pods matching a lebel-
# kubectl get pods -l app=dev
# Now give a list where 'dev' label is not present
# kubectl get poda -l app!=dev
# Now if u want to delete pod using label(all deleted where same label)
# kubectl delete pod -l app=dev
