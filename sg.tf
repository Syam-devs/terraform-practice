resource "aws_instance" "ec2_instance" {
  count                  = length(var.names)
  ami                    = local.ami_id
  instance_type          = var.names[count.index] == "mysql" ? "t3.small" : "t3.micro"
  vpc_security_group_ids = local.vpc_security
  tags = merge(
    var.common_tags,
    {
      component = var.names[count.index]
      Name = var.names[count.index]
    }
  )

  provisioner "local-exec" {
    command = "echo The server's IP address is ${self.private_ip} > inventory "
    on_failure = continue
  }

  connection {
    type     = "ssh"
    user     = "ec2-user"
    password = "DevOps321"
    host     = self.public_ip
  }
  provisioner "remote-exec" {
    inline = [
        "sudo dnf install nginx",
        "sudo systemctl start nginx",
    ]
  }
  provisioner "remote-exec" {
    when    = destroy
    inline = [ "sudo systemctl stop nginx" ]
  }
}



resource "aws_security_group" "allow_all" {
  name        = "allow_all"
  description = "Allow all"

  dynamic "ingress" {
    for_each = var.dynamic_block_ingress
    content {
      from_port        = ingress.value["from_port"]
      to_port          = ingress.value["to_port"]
      protocol         = "tcp"
      cidr_blocks      = var.cidr_blocks
      ipv6_cidr_blocks = ["::/0"]
    }
  }


  egress {
    from_port        = 0
    to_port          = 0
    protocol         = "-1"
    cidr_blocks      = var.cidr_blocks
    ipv6_cidr_blocks = ["::/0"]
  }

  tags = merge(
    var.common_tags,
    {
      Name = "allow-all"
    }
  )
}