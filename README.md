# EKS (Terraform)

Creates:
- 1 EKS cluster (existing VPC + security group)
- 2 EKS managed node groups:
  - `*-custom` (configurable scaling, labels, optional taints)
  - `*-tainted-2` (exactly 2 workers with a taint)

## Prereqs
- Terraform >= 1.3
- AWS credentials configured (e.g. env vars or AWS profile)
- The IAM roles you provided already exist and have the required EKS policies attached

## Usage

```powershell
cd terraform/eks
terraform init
terraform apply -var="region=us-east-1"
```

If you want to explicitly control subnets instead of using all subnets in the VPC:

```powershell
terraform apply -var="region=us-east-1" -var='subnet_ids=["subnet-abc","subnet-def"]'
```

