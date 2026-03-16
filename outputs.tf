output "cluster_name" {
  value       = aws_eks_cluster.this.name
  description = "EKS cluster name."
}

output "cluster_endpoint" {
  value       = aws_eks_cluster.this.endpoint
  description = "EKS cluster API endpoint."
}

output "cluster_ca_data" {
  value       = aws_eks_cluster.this.certificate_authority[0].data
  description = "Base64 encoded cluster certificate authority data."
}

output "cluster_security_group_id" {
  value       = aws_eks_cluster.this.vpc_config[0].cluster_security_group_id
  description = "Cluster-created security group id."
}

output "subnet_ids_used" {
  value       = local.subnet_ids
  description = "Subnet ids used by the cluster and node groups."
}

output "custom_node_group_name" {
  value       = aws_eks_node_group.custom.node_group_name
  description = "Name of the custom managed node group."
}

output "tainted_node_group_name" {
  value       = aws_eks_node_group.tainted_two.node_group_name
  description = "Name of the tainted 2-node managed node group."
}

