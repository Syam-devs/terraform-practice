data "aws_ami" "ami_id" {
   

  filter {
    name   = "name"
    values = ["RHEL-9-DevOps-Practice"]
  }
}

output "ami" {
  value = data.aws_ami.ami_id.id
}

output "instance"{
    value = local.instance
}
