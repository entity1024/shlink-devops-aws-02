data "aws_region" "current" {}

locals {
  project_name = "shlink"
  region       = data.aws_region.current.region

  # Red
  vpc_cidr             = "10.0.0.0/16"
  availability_zones   = ["us-east-2a", "us-east-2b"]
  public_subnet_cidrs  = ["10.0.1.0/24", "10.0.2.0/24"]
  private_subnet_cidrs = ["10.0.11.0/24", "10.0.12.0/24"]

  # Base de datos. Mismo major que compose/docker-compose.yml (postgres:16.16);
  # con solo el major AWS elige la menor disponible.
  postgres_version = "16"
  db_user          = "shlinkadmin"

  # Alarmas
  alarm_period_seconds      = 300
  alarm_evaluation_periods  = 2
  alarm_datapoints_to_alarm = 2
  alarm_min_requests        = 10 # evita falsos positivos con trafico casi nulo
}
