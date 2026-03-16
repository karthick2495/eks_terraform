variable "region" {
  type        = string
  description = "AWS region to deploy into."
  default     = "ap-southeast-1"
}

variable "environment" {
  type        = string
  description = "Environment tag value (e.g. dev/stage/prod)."
  default     = "dev"
}

variable "tags" {
  type        = map(string)
  description = "Extra tags to apply to all resources."
  default     = {}
}

variable "cluster_name" {
  type        = string
  description = "EKS cluster name."
  default     = "karthick_cluster"
}

variable "kubernetes_version" {
  type        = string
  description = "EKS Kubernetes version (e.g. 1.29). Set null to let AWS pick the default."
  default     = null
}

variable "cluster_role_arn" {
  type        = string
  description = "Existing IAM role ARN for the EKS control plane."
  default     = "arn:aws:iam::004044088274:role/eks-cluster-role"
}

variable "node_role_arn" {
  type        = string
  description = "Existing IAM role ARN for EKS managed node groups."
  default     = "arn:aws:iam::004044088274:role/eks-node-role"
}

variable "vpc_id" {
  type        = string
  description = "Existing VPC id."
  default     = "vpc-0f6e48638be377239"
}

variable "subnet_ids" {
  type        = list(string)
  description = "Subnet ids for the cluster/node groups. If empty, all subnets in vpc_id are used."
  default     = []
}

variable "cluster_security_group_id" {
  type        = string
  description = "Existing security group id to associate with the cluster control plane ENIs."
  default     = "sg-0ed3f93c5f077f824"
}

variable "enabled_cluster_log_types" {
  type        = list(string)
  description = "Control plane log types to enable."
  default     = ["api", "audit", "authenticator", "controllerManager", "scheduler"]
}

variable "endpoint_private_access" {
  type        = bool
  description = "Whether the EKS endpoint is reachable privately within the VPC."
  default     = true
}

variable "endpoint_public_access" {
  type        = bool
  description = "Whether the EKS endpoint is reachable publicly."
  default     = true
}

variable "public_access_cidrs" {
  type        = list(string)
  description = "Allowed CIDRs for public access to the EKS endpoint when endpoint_public_access=true."
  default     = ["0.0.0.0/0"]
}

variable "node_group_max_unavailable_percentage" {
  type        = number
  description = "Rolling update disruption budget for managed node groups."
  default     = 2
}

variable "custom_node_group_instance_types" {
  type        = list(string)
  description = "EC2 instance types for the custom node group."
  default     = ["t3.medium"]
}

variable "custom_node_group_capacity_type" {
  type        = string
  description = "ON_DEMAND or SPOT."
  default     = "ON_DEMAND"
}

variable "custom_node_group_ami_type" {
  type        = string
  description = "Managed node group AMI type (e.g. AL2_x86_64, AL2_ARM_64, BOTTLEROCKET_x86_64)."
  default     = null
}

variable "custom_node_group_disk_size" {
  type        = number
  description = "Disk size in GiB for the custom node group."
  default     = 30
}

variable "custom_node_group_min_size" {
  type        = number
  description = "Minimum nodes for the custom node group."
  default     = 2
}

variable "custom_node_group_max_size" {
  type        = number
  description = "Maximum nodes for the custom node group."
  default     = 4
}

variable "custom_node_group_desired_size" {
  type        = number
  description = "Desired nodes for the custom node group."
  default     = 2
}

variable "custom_node_group_labels" {
  type        = map(string)
  description = "Kubernetes labels for the custom node group."
  default = {
    "workload" = "general"
  }
}

variable "custom_node_group_taints" {
  type = list(object({
    key    = string
    value  = string
    effect = string
  }))
  description = "Optional taints for the custom node group."
  default     = []
}

variable "tainted_node_group_instance_types" {
  type        = list(string)
  description = "EC2 instance types for the tainted 2-node group."
  default     = ["t3.medium"]
}

variable "tainted_node_group_capacity_type" {
  type        = string
  description = "ON_DEMAND or SPOT for the tainted node group."
  default     = "ON_DEMAND"
}

variable "tainted_node_group_ami_type" {
  type        = string
  description = "Managed node group AMI type for the tainted node group."
  default     = null
}

variable "tainted_node_group_disk_size" {
  type        = number
  description = "Disk size in GiB for the tainted node group."
  default     = 50
}

variable "tainted_node_group_labels" {
  type        = map(string)
  description = "Kubernetes labels for the tainted node group."
  default = {
    "workload" = "dedicated"
  }
}

variable "tainted_node_group_taint_key" {
  type        = string
  description = "Taint key for the tainted node group."
  default     = "dedicated"
}

variable "tainted_node_group_taint_value" {
  type        = string
  description = "Taint value for the tainted node group."
  default     = "true"
}

variable "tainted_node_group_taint_effect" {
  type        = string
  description = "Taint effect: NO_SCHEDULE, PREFER_NO_SCHEDULE, or NO_EXECUTE."
  default     = "NO_SCHEDULE"
}
