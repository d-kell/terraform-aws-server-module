module "server" {
  source        = "./modules/server"
  name          = "lab-server"
  message       = "Reusable Terraform FTW"
  vpc_id        = data.aws_vpc.default.id
  subnet_id     = data.aws_subnets.default.ids[0]
  ami_id        = data.aws_ami.amzn2.id
  instance_type = "t2.micro"

  ingress_ports = [22, 8080] # dynamic block in action
  allocate_eip  = true       # conditional resource in action

  extra_tags = {
    env = "lab"
  }
}

data "aws_vpc" "default" {
  default = true
}

data "aws_subnets" "default" {
  filter {
    name   = "vpc-id"
    values = [data.aws_vpc.default.id]
  }
}

data "aws_ami" "amzn2" {
  most_recent = true
  owners      = ["amazon"]
  filter {
    name   = "name"
    values = ["amzn2-ami-hvm-*-x86_64-gp2"]
  }
}
