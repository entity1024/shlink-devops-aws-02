output "vpc_id" {
  value = aws_vpc.main.id
}

output "alb_dns_name" {
  value = aws_lb.main.dns_name
}

output "ecr_repository_url" {
  value = aws_ecr_repository.shlink.repository_url
}

output "ecs_cluster_name" {
  value = aws_ecs_cluster.main.name
}

output "ecs_service_name" {
  value = aws_ecs_service.shlink.name
}

output "initial_api_key_secret_arn" {
  value = aws_secretsmanager_secret.initial_api_key.arn
}

output "database_endpoint" {
  value = aws_db_instance.main.endpoint
}

output "dashboard_url" {
  description = "URL de la consola al dashboard RED/USE"
  value       = "https://${local.region}.console.aws.amazon.com/cloudwatch/home?region=${local.region}#dashboards:name=${aws_cloudwatch_dashboard.main.dashboard_name}"
}

output "alerts_sns_topic_arn" {
  value = aws_sns_topic.alerts.arn
}

output "alarm_names" {
  value = [
    aws_cloudwatch_metric_alarm.slo_availability.alarm_name,
    aws_cloudwatch_metric_alarm.slo_latency.alarm_name,
    aws_cloudwatch_metric_alarm.unhealthy_hosts.alarm_name,
  ]
}
