# CPU Utilization Alarm
resource "aws_cloudwatch_metric_alarm" "cpu_alarm" {
  alarm_name          = "Project5-HighCPU"
  comparison_operator = "GreaterThanThreshold"
  evaluation_periods  = "1"
  metric_name         = "CPUUtilization"
  namespace           = "AWS/EC2"
  period              = "300"
  statistic           = "Average"
  threshold           = "70"
  alarm_description   = "Alarm when CPU exceeds 70%"
  dimensions = {
    InstanceId = aws_instance.project5_ec2.id
  }

  alarm_actions = []  # Optional: attach SNS or Lambda later
}

# Instance Status Check Alarm
resource "aws_cloudwatch_metric_alarm" "status_alarm" {
  alarm_name          = "Project5-InstanceStatus"
  comparison_operator = "LessThanThreshold"
  evaluation_periods  = "1"
  metric_name         = "StatusCheckFailed"
  namespace           = "AWS/EC2"
  period              = "300"
  statistic           = "Maximum"
  threshold           = "1"
  alarm_description   = "Alarm if EC2 fails status check"
  dimensions = {
    InstanceId = aws_instance.project5_ec2.id
  }

  alarm_actions = []  # Optional: attach Lambda for auto-restart
}
