variable "region" {
  description = "The AWS region to create resources in"
  type        = string
  default     = "us-east-1"
}

variable "instance_name" {
  description = "The name of the EC2 instance"
  type        = string
  default     = "MyEC2Instance"
}

variable "vpc_cidr" {
  description = "The CIDR block for the VPC"
  type        = string
  default     = "10.0.0.0/16"
}

variable "subnet_cidr" {
  description = "The CIDR block for the subnet"
  type        = list(string)
  default     = ["10.0.1.0/24", "10.0.2.0/24", "10.0.3.0/24"]
}

variable "instance_config" {
  description = "Configuration for the EC2 instance"
  type = object({
    ami  = string
    type = string
  })
  default = {
    ami  = "ami-03131b864b200af53"
    type = "t2.nano"
  }
}

variable "map_of_objects" {
  description = "A map of objects with string keys and object values"
  type = map(object({
    ami  = string
    type = string
    name = string
  }))
  default = {
    "dev" = {
      ami  = "ami-03131b864b200af53"
      type = "t2.nano"
      name = "MyEC2Instance_dev"
    },
    "prod" = {
      ami  = "ami-03131b864b200af53"
      type = "t2.micro"
      name = "MyEC2Instance_prod"
    }
  }
}