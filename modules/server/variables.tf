variable "name" { type = string }

variable "message" { type = string }

variable "vpc_id" { type = string }

variable "subnet_id" { type = string }

variable "ami_id" { type = string }

variable "instance_type" {
  type    = string
  default = "t3.micro"
}

# Dynamic block driver: list of ports to open
variable "ingress_ports" {
  type    = list(number)
  default = [22, 80, 443]
}

# Conditional resource toggle
variable "allocate_eip" {
  type    = bool
  default = false
}

# Optional extra tags
variable "extra_tags" {
  type    = map(string)
  default = {}
}
