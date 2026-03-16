locals {
  subnet_ids = length(var.subnet_ids) > 0 ? var.subnet_ids : data.aws_subnets.selected.ids
  tags = merge(
    {
      "ManagedBy"   = "Terraform"
      "Terraform"   = "true"
      "Environment" = var.environment
    },
    var.tags
  )
}

data "aws_vpc" "selected" {
  id = var.vpc_id
}

data "aws_subnets" "selected" {
  filter {
    name   = "vpc-id"
    values = [var.vpc_id]
  }
}

resource "aws_eks_cluster" "this" {
  name     = var.cluster_name
  role_arn = var.cluster_role_arn

  version = var.kubernetes_version

  enabled_cluster_log_types = var.enabled_cluster_log_types

  vpc_config {
    subnet_ids              = local.subnet_ids
    security_group_ids      = [var.cluster_security_group_id]
    endpoint_private_access = var.endpoint_private_access
    endpoint_public_access  = var.endpoint_public_access
    public_access_cidrs     = var.public_access_cidrs
  }

  tags = local.tags
}

resource "aws_eks_node_group" "custom" {
  cluster_name    = aws_eks_cluster.this.name
  node_group_name = "${var.cluster_name}-custom"
  node_role_arn   = var.node_role_arn
  subnet_ids      = local.subnet_ids

  ami_type       = var.custom_node_group_ami_type
  capacity_type  = var.custom_node_group_capacity_type
  disk_size      = var.custom_node_group_disk_size
  instance_types = var.custom_node_group_instance_types

  labels = var.custom_node_group_labels

  dynamic "taint" {
    for_each = var.custom_node_group_taints
    content {
      key    = taint.value.key
      value  = taint.value.value
      effect = taint.value.effect
    }
  }

  scaling_config {
    min_size     = var.custom_node_group_min_size
    max_size     = var.custom_node_group_max_size
    desired_size = var.custom_node_group_desired_size
  }

  update_config {
    max_unavailable_percentage = var.node_group_max_unavailable_percentage
  }

  tags = local.tags
}

resource "aws_eks_node_group" "tainted_two" {
  cluster_name    = aws_eks_cluster.this.name
  node_group_name = "${var.cluster_name}-tainted-2"
  node_role_arn   = var.node_role_arn
  subnet_ids      = local.subnet_ids

  ami_type       = var.tainted_node_group_ami_type
  capacity_type  = var.tainted_node_group_capacity_type
  disk_size      = var.tainted_node_group_disk_size
  instance_types = var.tainted_node_group_instance_types

  labels = var.tainted_node_group_labels

  taint {
    key    = var.tainted_node_group_taint_key
    value  = var.tainted_node_group_taint_value
    effect = var.tainted_node_group_taint_effect
  }

  scaling_config {
    min_size     = 2
    max_size     = 2
    desired_size = 2
  }

  update_config {
    max_unavailable = 1
  }

  tags = local.tags
}

