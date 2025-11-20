variable "ami_id" {
  description = "ec2 instance ami"
  type        = string
  default     = "ami-09c813fb71547fc4f"

}

variable "instance_type" {
  default = "t3.micro"
}

variable "ec2_tags" {
  type = map(string)
  default = {
    name    = "helloworld"
    project = "roboshop"
  }
}

# variable "from_port" {
#     default = 0 
# }

# variable "to_port" {
#     default = 0 
# }

variable "cidr_blocks" {
  type    = list(string)
  default = ["0.0.0.0/0"]
}
variable "project" {
    default = "roboshop"
}
variable "component" {
    default = "frontend"
}

variable "environment" {
  default = "dev"
}

variable "names" {
  default = ["mongodb"]
}

variable "common_tags"{
    default = {
        project = "roboshop"
        terraform = "true"
    }   
}
variable "variable_tags" {
    default = {
        component = "ec2"
        Name = "roboshop"
    }
}

variable "dynamic_block_ingress" {
  default = [
    {
      from_port = 22
      to_port   = 22
    },
    {
      from_port = 80
      to_port   = 80
    },
    {
      from_port = 8080
      to_port   = 8080
    }
  ]
}