# azurerm_kubernetes_services
🚀A collection of AKS infrastructure and Kubernetes manifests using Terraform for Dev, Pre-Production, and Production environments.
 kubectl get node
# kubectl apply -f .\Nginx-pod.yml  
# kubectl get pod
# kubectl apply -f .\Nginx-pod.yml  
# If u want to add a lebel to add existing pod-
# kubectl label pods <podname> labelname(name=dev)
# kubectl get pods --show-labels | grep -i env
# kubectl node pods --show-labels | grep -i env
# Now list pods matching a lebel-
# kubectl get pods -l app=dev
# Now give a list where 'dev' label is not present
# kubectl get poda -l app!=dev
# Now if u want to delete pod using label(all deleted where same label)
# kubectl delete pod -l app=dev

# kubectl label node node01 app=nginx
#  kubectl get node --show-labels|grep app
#  kubectl describe pod nginx-deployment-9945886cf-hszj6
#  kubectl get node --show-labels|grep dev
#  kubectl get node --show-labels
#  kubectl get node --show-labels|grep dev
#  kubectl get node --show-labels|grep -i dev
#  kubectl get node --show-labels
#  kubectl get node
#  kubectl edit node node01
#  kubectl get pod -o wide
# kubectl delete  pod nginx-deployment-6594dc65c6-7mmmk
#  kubectl edit node node01
#  kubectl label node controlplane isWorker=yes  
# kubectl label node node01 isWorker=yes 

# controller deployment cmd
# vi sts.yml
# kubectl apply -f sts.yaml 
# kubectl get pod
# kubectl get sts
# kubectl get sts
# kubectl get pvc
# kubectl describe po |grep -i image
# kubectl rollout histroy postgres
# kubectl rollout history postgres
# kubectl rollout  history sts  postgres
# vi sts.yaml 
# kubectl apply -f sts.yaml 
# kubectl describe po |grep -i image
# kubectl rollout  history sts  postgres
# kubectl get pvc
# vi sts.yaml 
# kubectl apply -f sts.yaml 
# kubectl describe po |grep -i image
# kubectl rollout  history sts  postgres
# kubectl get controllerrevision
# kubectl get all
# kubectl api-resources
# kubectl api-resources|grep revi
# kubectl get controllerrevision
# kubectl rollout  history sts  postgres
# kubectl rollout  undo  sts  postgres --to-revision=1
# kubectl get pod
# kubectl describe po |grep -i image
# kubectl rollout  undo  sts  postgres 
# kubectl describe po |grep -i image
# kubectl rollout  history sts  postgres
# kubectl apply  -f sts.yaml 
# kubectl rollout  history sts  postgres 
# kubectl get sts
# kubectl describe  sts |grep -i image
# kubectl delete pod postgres-0 
# kubectl describe po |grep -i image
# kubect get sts
# kubectl delete sts postgres
# kubectl delete pod nginx-ds-kh7vh
# kubectl get pod -o wide
# kubectl get ds
# kubectl delete ds nginx-ds
# kubectl get ds
# kubectl get pod
# kubectl get node
# kubectl cordon node01
# kubectl get node
# kubectl uncordon node01
# kubectl delete pod nginx-deployment-6946987795-fg2q4 nginx-deployment-6946987795-pp6j6
# kubectl get pod -o wide
# kubectl get deploy
# kubectl delete deploy nginx-deployment
# kubectl cordon node01
# kubectl apply -f ds.yaml 
# kubectl get pod -o wide
# history