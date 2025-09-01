provider "aws" {
  region = var.aws_region
}

# For creating new VPC
#resource "aws_vpc" "main" {
#  cidr_block = "10.0.0.0/16"
#}

# For creating new subnet
# resource "aws_subnet" "main" {
#   vpc_id            = aws_vpc.main.id
#   cidr_block        = "10.0.1.0/24"
#   availability_zone = var.availability_zone
# }

# Using Newly created resources
# resource "aws_instance" "web" {
#   ami           = "ami-0fc5d935ebf8bc3bc"  # Amazon Linux 2023 (update if needed)
#   instance_type = "t2.micro"
#   subnet_id     = aws_subnet.main.id

#   tags = {
#     Name = "TerraformEC2"
#   }
# }

resource "aws_instance" "web" {
  ami                         = "ami-00ca32bbc84273381" # find the AMI ID of Amazon Linux 2023  instance_type               = "t2.micro"
  subnet_id                   = "subnet-046d157c2a9b3a092"  #Public Subnet ID, e.g. subnet-xxxxxxxxxxx
  instance_type               = "t2.micro"               # ✅ Required argument
  associate_public_ip_address = true
  key_name                    = "shilpa-key-pair" #Change to your keyname, e.g. jazeel-key-pair
  vpc_security_group_ids = [aws_security_group.allow_ssh.id]
 
  tags = {
    Name = "${var.name}-ec2"    #Prefix your own name, e.g. jazeel-ec2
  }
}

resource "aws_security_group" "allow_ssh" {
  name        = "shilpa-terraform-security-group" #Security group name, e.g. jazeel-terraform-security-group
  description = "Allow SSH inbound"
  vpc_id      = data.aws_vpc.selected.id  #VPC ID (Same VPC as your EC2 subnet above), E.g. vpc-xxxxxxx
}

resource "aws_vpc_security_group_ingress_rule" "allow_tls_ipv4" {
  security_group_id = aws_security_group.allow_ssh.id
  cidr_ipv4         = "0.0.0.0/0"  
  from_port         = 22
  ip_protocol       = "tcp"
  to_port           = 22
}

resource "aws_ebs_volume" "data" {
  availability_zone = var.availability_zone #aws_subnet.main.availability_zone
  size              = 1  # GB
  tags = {
    Name = "TerraformEBS"
  }
}

resource "aws_volume_attachment" "ebs_att" {
  device_name = "/dev/sdf"
  volume_id   = aws_ebs_volume.data.id
  instance_id = aws_instance.web.id
}