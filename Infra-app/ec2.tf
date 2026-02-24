# key pair
resource "aws_key_pair" "ec2_key" {
  key_name   = "${var.env}-infra-app-key"
  public_key = file("terra-key-ec2.pub")

  tags = {
    Environment = var.env
  }
}


# vpc & security groups

resource "aws_default_vpc" "default" {
  # can leave empty
}

resource "aws_security_group" "my_sg" {
  name        = "${var.env}-infra-app-sg"
  description = "terraform generated sg"
  vpc_id      = aws_default_vpc.default.id #interpolation 

  # inbound rules / ingress
  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "TCP"
    cidr_blocks = ["0.0.0.0/0"]
    description = "ssh open"
  }

  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "TCP"
    cidr_blocks = ["0.0.0.0/0"]
    description = "https"
  }
  tags = {
    Name = "${var.env}-infra-app-sg"
  }


  # outbound rules / egress

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

}
# ec2 instance

resource "aws_instance" "terra-ec2" {
  count = var.instance_count
  
  depends_on      = [aws_security_group.my_sg]
  key_name        = aws_key_pair.ec2_key.key_name
  security_groups = [aws_security_group.my_sg.name]
  instance_type   = var.instance_type
  ami             = var.ec2_ami_id #ubuntu
  
  root_block_device {
    volume_size = var.env == "prod" ? 20 : 10
    volume_type = "gp3"
  }
  tags = {
    Name = "${var.env}-infra-app-instance"
    Environment = var.env
  }
}   
