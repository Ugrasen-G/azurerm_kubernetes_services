# Helm Folder Structure and Commands (Kubernetes)

Helm is a package manager for Kubernetes. It uses Charts to define, configure, install, upgrade, and manage Kubernetes applications.

## 1. Helm folder structure

Create a new Helm chart using:

bash
```
helm create myapp
```

This generates the following structure:

myapp/

Chart.yaml

Chart metadata

values.yaml

Default configuration

.helmignore

Files to exclude

templates/

deployment.yaml

service.yaml

ingress.yaml

serviceaccount.yaml

hpa.yaml

\_helpers.tpl

NOTES.txt

Kubernetes manifests and reusable templates

charts/

Dependencies

crds/ (optional)

### Important files explained

| File/folder | Purpose |
| --- | --- |
| `Chart.yaml` | Chart name, version, app version, dependencies |
| `values.yaml` | Default values such as image, replicas, ports |
| `templates/deployment.yaml` | Generates a Kubernetes Deployment |
| `templates/service.yaml` | Generates a Kubernetes Service |
| `templates/ingress.yaml` | Generates an Ingress if enabled |
| `templates/_helpers.tpl` | Reusable template helpers |
| `templates/NOTES.txt` | Instructions displayed after installation |
| `charts/` | Packaged chart dependencies |
| `crds/` | Custom Resource Definitions, if needed |

## 2. Common Helm commands

### Create and inspect a chart

bash
```
# Create a new chart
helm create myapp

# List files
ls -R myapp

# Validate chart structure and templates
helm lint myapp

# Render Kubernetes YAML locally
helm template myapp ./myapp

# Render using a custom values file
helm template myapp ./myapp -f values-dev.yaml

# Package chart into a .tgz file
helm package myapp
```

### Install and manage releases

bash
```
# Install a chart
helm install myapp ./myapp

# Install in a specific namespace
helm install myapp ./myapp -n dev --create-namespace

# List installed releases
helm list -A

# Check release status
helm status myapp -n dev

# Upgrade a release
helm upgrade myapp ./myapp -n dev

# Upgrade or install if it does not exist
helm upgrade --install myapp ./myapp -n dev

# Roll back to the previous revision
helm rollback myapp 1 -n dev

# Uninstall a release
helm uninstall myapp -n dev
```

### Work with values

bash
```
# Display the chart's default values
helm show values ./myapp

# View values configured for an installed release
helm get values myapp -n dev

# View all computed values
helm get values myapp -n dev -a

# Override values from the command line
helm install myapp ./myapp \
  --set replicaCount=3 \
  -n dev

# Use a custom values file
helm upgrade --install myapp ./myapp \
  -f values-dev.yaml \
  -n dev
```

### Debug and troubleshoot

bash
```
# Validate templates
helm lint ./myapp

# Preview generated manifests
helm template myapp ./myapp --debug

# Simulate an install or upgrade
helm upgrade --install myapp ./myapp \
  -n dev --dry-run --debug

# Show rendered manifests for an installed release
helm get manifest myapp -n dev

# View release history
helm history myapp -n dev

# List releases in a namespace
helm list -n dev
```

## 3. Example: Deployment template and values

`values.yaml`

yaml
```
replicaCount: 2

image:
  repository: nginx
  tag: "1.28"
  pullPolicy: IfNotPresent

service:
  type: ClusterIP
  port: 80
```

`templates/deployment.yaml`

yaml
```
apiVersion: apps/v1
kind: Deployment
metadata:
  name: {{ .Release.Name }}
spec:
  replicas: {{ .Values.replicaCount }}
  selector:
    matchLabels:
      app: {{ .Release.Name }}
  template:
    metadata:
      labels:
        app: {{ .Release.Name }}
    spec:
      containers:
        - name: nginx
          image: "{{ .Values.image.repository }}:{{ .Values.image.tag }}"
          ports:
            - containerPort: 80
```

The key syntax is:

- `{{ .Values.replicaCount }}` reads a value from `values.yaml`.
- `{{ .Release.Name }}` reads the release name.
- `{{ .Values.image.repository }}` reads the image repository.

For example, if you install with `helm install web ./myapp`, Helm renders the release name as `web` and the replica count as `2`.

## 4. Helm workflow

1. Create chart

`helm create myapp`

2. Configure

Edit `values.yaml` and `templates/`

3. Validate and preview

`helm lint` → `helm template`

4. Deploy to Kubernetes

`helm upgrade --install`

## 5. Helm repository commands

bash
```
# Add a chart repository
helm repo add bitnami https://charts.bitnami.com/bitnami

# Update repository indexes
helm repo update

# Search charts
helm search repo nginx

# Show chart information
helm show chart bitnami/nginx

# Install a chart from a repository
helm install my-nginx bitnami/nginx -n dev --create-namespace
```

Remember: A chart is the package, a release is an installed instance of that chart, and `values.yaml` provides the default configuration that templates use to generate Kubernetes manifests.