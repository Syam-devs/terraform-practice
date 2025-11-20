locals {
    vpc_security = [aws_security_group.allow_all.id]
}

locals {
    ami_id = data.aws_ami.ami_id.id
}

locals {
    instance = "${var.project}-${var.environment}-${var.component}"
}

# locals {
#     instance_type = var.names[count.index] == "mysql" ? "t3.small" : "t3.micro"
# }