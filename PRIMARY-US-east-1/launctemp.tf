
# Frontend AMI Data Source
data "aws_ami" "frontend" {
  most_recent = true
  owners      = ["self"]

  filter {
    name   = "name"
    values = ["fami-1"]
  }
}

# Frontend Launch Template
resource "aws_launch_template" "frontend" {
  name                   = "frontend-terraform"
  description            = "Launch template for frontend"
  image_id               = data.aws_ami.frontend.id
  instance_type          = "t3.micro"
  vpc_security_group_ids = [aws_security_group.frontend-server-sg.id]
  key_name               = "us-east-1" # e.g., "my-ec2-keypair"
  update_default_version = true

  tag_specifications {
    resource_type = "instance"
    tags = {
      Name = "frontend-terraform"
    }
  }
}

###################################################################################
# Backend AMI Data Source
data "aws_ami" "backend" {
  most_recent = true
  owners      = ["self"]

  filter {
    name   = "name"
    values = ["bami-2"]
  }
}

# Backend Launch Template
resource "aws_launch_template" "backend" {
  name                   = "backend-terraform"
  description            = "Launch template for backend"
  image_id               = data.aws_ami.backend.id
  instance_type          = "t3.micro"
  vpc_security_group_ids = [aws_security_group.backend-server-sg.id]
  key_name               = "us-east-1"
  update_default_version = true

  tag_specifications {
    resource_type = "instance"
    tags = {
      Name = "backend-terraform"
    }
  }
}
