output "vpc_id" {
  value = aws_vpc.main_vpc.id
}

output "alb_role_arn" {
  value = aws_iam_role.alb_controller.arn
}

output "eks_cluster_name" {
  value = aws_eks_cluster.eks_cluster.name
}

output "eks_cluster_endpoint" {
  value = aws_eks_cluster.eks_cluster.endpoint
}

output "admin_role_arn"  { 
  value = aws_iam_role.eks_role.arn 
}

output "admin_command" {
  value = "aws eks --region ${var.region} update-kubeconfig --name ${aws_eks_cluster.eks_cluster.name}"
}

output "alb_controller_role_arn" {
  value = aws_iam_role.alb_controller.arn
}