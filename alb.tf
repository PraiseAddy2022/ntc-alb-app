# Target Group

resource "aws_lb_target_group" "app_tg" {
  name     = "application-lb-tg"
  port     = 80
  protocol = "HTTP"
  vpc_id   = aws_vpc.loadbalancer.id
  target_type = "instance"

  health_check {
    enabled             = true
    path                = "/"
    interval            = 10
    timeout             = 6
    healthy_threshold   = 3
    unhealthy_threshold = 3
    matcher             = 200
  }
depends_on = [ aws_vpc.loadbalancer ]
  tags = {
    Name = "application-lb-tg"
  }
}

# Target Group Attachments
resource "aws_lb_target_group_attachment" "webserver1_attach" {
  target_group_arn = aws_lb_target_group.app_tg.arn
  target_id        = aws_instance.webserver1.id
  port             = 80
}

resource "aws_lb_target_group_attachment" "webserver2_attach" {
  target_group_arn = aws_lb_target_group.app_tg.arn
  target_id        = aws_instance.webserver2.id
  port             = 80
}

# Application Load Balancer
resource "aws_lb" "app_lb" {
  name               = "my-application-lb"
  internal           = false                
  load_balancer_type = "application"
  security_groups    = [aws_security_group.alb_sg.id]
  subnets            = [aws_subnet.public_subnet_1.id, aws_subnet.public_subnet_2.id]
  enable_deletion_protection = false
  tags = {
    Name = "my-application-lb"
  }
}

# Listener
resource "aws_lb_listener" "http_listener" {
  load_balancer_arn = aws_lb.app_lb.arn
  port              = 80
  protocol          = "HTTP"

  default_action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.app_tg.arn
  }
}