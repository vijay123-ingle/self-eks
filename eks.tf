module "eks" {
  source  = "terraform-aws-modules/eks/aws"
  version = "~> 21.0"

  name               = "${var.name}-cluster"
  kubernetes_version = "1.31"

  addons = {
    coredns                = { most_recent = true }
    kube-proxy             = { most_recent = true }
    vpc-cni                = {

      addon_version = "v1.20.1-eksbuild.3"
      before_compute = true
    }
  }

  # Optional
  endpoint_public_access = true
  enable_cluster_creator_admin_permissions = true


  vpc_id                   = module.vpc.vpc_id
  subnet_ids               = module.vpc.private_subnets
  control_plane_subnet_ids = module.vpc.intra_subnets

  # EKS Managed Node Group(s)
  eks_managed_node_groups = {
    nodegroup = {
      # Starting on 1.30, AL2023 is the default AMI type for EKS managed node groups
      instance_types = ["t3.small"]
      attach_cluster_primary_security_group = true

      min_size     = 2
      max_size     = 3
      desired_size = 2
    }
  }

  tags = {
    Environment = var.env
    Terraform   = "true"
  }
}



# module "eks" {
#   source  = "terraform-aws-modules/eks/aws"
#   version = "~> 20.31"

#   cluster_name    = "${var.name}-cluster"
#   cluster_version = "1.31"

#   cluster_endpoint_public_access = true

#   vpc_id = module.vpc.default_vpc_id
#   subnet_ids = module.vpc.private_subnets

#   cluster_addons = {
#     coredns                = {
#         most_recent = true
#     }
#     kube-proxy             = {
#         most_recent = true
#     }
#     vpc-cni                = {
#         most_recent = true
#     }
#   }  

#   control_plane_subnet_ids = module.vpc.intra_subnets

#    eks_managed_node_group_defaults = {
#     instance_types = ["t3.small"]
#     attach_cluster_primary_security_group = true
#   }

#   eks_managed_node_groups = {
#     my-eks-ng = {
#       # Starting on 1.30, AL2023 is the default AMI type for EKS managed node groups
#       instance_types = ["t3.small"]

#       min_size     = 2
#       max_size     = 3
#       desired_size = 2

#       capacity_type = "SPOT"
#     }
#   }

#   tags = {
#     Enviornment = var.env
#     terraform = "true"
#   }

# }  