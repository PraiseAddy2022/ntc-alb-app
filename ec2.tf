# EC2 Instance 1
resource "aws_instance" "webserver1" {
  ami                    = "ami-08982f1c5bf93d976"
  instance_type          = "t2.micro"
  user_data              = file("setup.sh")
  subnet_id              = aws_subnet.private_subnet_1.id
  vpc_security_group_ids = [aws_security_group.web_sg.id]
  associate_public_ip_address = false
  tags = {
    Name       = "webserver1"
    env        = "dev"
  }
}

resource "aws_instance" "webserver2" {
  ami                    = "ami-08982f1c5bf93d976"
  instance_type          = "t2.micro"
  user_data              = file("setup.sh")
  subnet_id              = aws_subnet.private_subnet_2.id
  vpc_security_group_ids = [aws_security_group.web_sg.id]
  associate_public_ip_address = false
  tags = {
    Name       = "webserver2"
    env        = "dev"
  }
}