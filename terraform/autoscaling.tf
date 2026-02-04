# Configuración simulada de Auto Scaling Group
# Basado en uso de CPU
resource "aws_autoscaling_group" "example" {
  launch_configuration = aws_launch_configuration.example.id
  min_size             = 1
  max_size             = 5
  desired_capacity     = 2
  vpc_zone_identifier  = [aws_subnet.example.id]

  tag {
    key                 = "Name"
    value               = "example-asg"
    propagate_at_launch = true
  }
}