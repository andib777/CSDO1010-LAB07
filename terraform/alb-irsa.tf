##############################
# iam.tf — ALB IRSA (minimal)
##############################
variable "sa_namespace" {
  type    = string
  default = "kube-system"
}

variable "sa_name" {
  type    = string
  default = "aws-load-balancer-controller"
}

variable "alb_role_name" {
  type    = string
  default = null # defaults to "ALBControllerRole-<cluster_name>"
}

# EKS cluster (for OIDC issuer)
data "aws_eks_cluster" "this" {
  name = aws_eks_cluster.eks_cluster.name
}
# OIDC provider for IRSA
resource "aws_iam_openid_connect_provider" "eks" {
  url             = data.aws_eks_cluster.this.identity[0].oidc[0].issuer
  client_id_list  = ["sts.amazonaws.com"]
  # Amazon root CA thumbprint for EKS OIDC (commercial partitions)
  thumbprint_list = ["9e99a48a9960b14926bb7f3b02e22da0afd10df6"]
}

locals {
  oidc_hostpath = replace(aws_iam_openid_connect_provider.eks.url, "https://", "")
  role_name     = coalesce(var.alb_role_name, "ALBControllerRole-${aws_eks_cluster.eks_cluster.name}")
}

# Trust policy: allow SA to assume role via OIDC
data "aws_iam_policy_document" "alb_trust" {
  statement {
    effect = "Allow"
    actions = ["sts:AssumeRoleWithWebIdentity"]

    principals {
      type        = "Federated"
      identifiers = [aws_iam_openid_connect_provider.eks.arn]
    }

    condition {
      test     = "StringEquals"
      variable = format("%s:aud", local.oidc_hostpath)
      values   = ["sts.amazonaws.com"]
    }

    condition {
      test     = "StringEquals"
      variable = format("%s:sub", local.oidc_hostpath)
      values   = [format("system:serviceaccount:%s:%s", var.sa_namespace, var.sa_name)]
    }
  }
}

# IAM role for AWS Load Balancer Controller (permissive, simple)
resource "aws_iam_role" "alb_controller" {
  name               = local.role_name
  assume_role_policy = data.aws_iam_policy_document.alb_trust.json
}

resource "aws_iam_role_policy_attachment" "alb_elb_full" {
  role       = aws_iam_role.alb_controller.name
  policy_arn = "arn:aws:iam::aws:policy/ElasticLoadBalancingFullAccess"
}

resource "aws_iam_role_policy_attachment" "alb_ec2_full" {
  role       = aws_iam_role.alb_controller.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonEC2FullAccess"
}

resource "aws_iam_role_policy_attachment" "alb_vpc_full" {
  role       = aws_iam_role.alb_controller.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonVPCFullAccess"
}

