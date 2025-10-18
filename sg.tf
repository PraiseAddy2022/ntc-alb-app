# Security Group for Application Load Balancer 
resource "aws_security_group" "alb_sg" {
  name        = "alb-security-group"
  description = "Security group with TCP ports 80 open"
  vpc_id      = aws_vpc.loadbalancer.id

  # Inbound Rules
  ingress {
    description = "Allow HTTP traffic from anywhere"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  # Outbound Rules
  egress {
    description = "Allow all outbound traffic"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "alb-security-group"
  }
}
// security group
resource "aws_security_group" "web_sg" {
  name        = "web-sg"
  description = "Security group with TCP ports 80 open"
  vpc_id      = aws_vpc.loadbalancer.id

  ingress {
    description = "Allow HTTP"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    //cidr_blocks = ["0.0.0.0/0"]
    security_groups = [aws_security_group.alb_sg.id]
  }

  egress {
    description = "Allow all outbound traffic"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "web-sg"
  }

}