# Create the EKS Cluster
resource "aws_eks_cluster" "eks_cluster" {
  name     = "${var.prefix}-eks-cluster"
  role_arn = aws_iam_role.eks_role.arn
  version  = "1.34"
  # Kubernetes version is 1.34 (as of 11 Nov 2025)
  # End of standard support for Kubernetes version 1.34 is December 1, 2026.

  vpc_config {
    subnet_ids = aws_subnet.public_subnet[*].id
  }

  depends_on = [aws_iam_role_policy_attachment.eks_policy]
}

# Create Worker Nodes
resource "aws_eks_node_group" "worker_nodes" {
  cluster_name    = aws_eks_cluster.eks_cluster.name
  node_group_name = "eks-worker-group"
  node_role_arn   = aws_iam_role.worker_node_role.arn
  subnet_ids      = aws_subnet.public_subnet[*].id

  scaling_config {
    desired_size = 1
    max_size     = 1
    min_size     = 1
  }

  instance_types = ["t3.medium"]

  remote_access {
    ec2_ssh_key = aws_key_pair.main.key_name
  }

  tags = {
    Name = "eks-worker-nodes"
  }
}