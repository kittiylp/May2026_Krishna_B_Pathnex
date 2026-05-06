provider "aws" {
  region = "us-east-2"
}

resource "aws_instance" "krishna" {
  ami                         = "ami-018d49b53eee64386"
  instance_type               = "t3.micro"
  count                       = 1
  key_name                    = "krishna-key"   # FIXED
  subnet_id                   = "subnet-0c002629721395ab5"
  vpc_security_group_ids      = ["sg-07fffe1e77f685ba4"]
  associate_public_ip_address = true            # IMPORTANT

  tags = {
    Name = "krishna-ec2-1"
  }
}

output "ec2_public_ips" {
  value = aws_instance.krishna[*].public_ip
}
