This File describes the steps for the technical assessment:
1- Clone Repo:
git clone https://github.com/sameh-Tawfiq/Microservices.git
2- Create Dockerfile:
cd Microservices
vi Dockerfile
docker build -t microservice:local .
# test the app 
docker run --rm -p 8080:8080 demo-microservice:latest
# in another terminal:
curl http://localhost:8080/products
3- Provision a Kubernetes Cluster using terraform
mkdir terraform
cd terraform
vi main.tf
vi variables.tf
vi outputs.tf
# To create the GKE cluster and artifact registry 
terraform init
terraform plan
terraform apply
4- Deploy microservice
# Authenticate Docker with Artifact Registry
gcloud auth configure-docker REGION-docker.pkg.dev
# Build the image and push it to registry
docker build -t us-central1-docker.pkg.dev/PROJECT_ID/myrepo/microservice-demo:v1 .
docker push us-central1-docker.pkg.dev/PROJECT_ID/myrepo/microservice-demo:v1
gcloud container clusters get-credentials mycluster --zone us-central1-c
kubectl apply -f k8s/deployment.yaml
5- expose the service - loadbalancer
kubectl apply -f k8s/service.yaml
Kubectl get svc
6- Setup CI/CD with github actions
Create .github/workflows/ci-cd-gke.yml
7- gcloud container clusters update mycluster --monitoring=SYSTEM,WORKLOAD
monitoring and logging enabled on cluster in gcp





