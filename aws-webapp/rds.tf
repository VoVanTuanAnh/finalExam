########################################
# Private Subnet 2 (AZ khác)
########################################

resource "aws_subnet" "private_2" {
  vpc_id            = aws_vpc.main.id
  cidr_block        = "10.0.3.0/24"
  availability_zone = "ap-southeast-1c"

  tags = {
    Name = "private-subnet-2"
  }
}

########################################
# RDS Security Group
########################################

resource "aws_security_group" "rds_sg" {
  name        = "rds-sg"
  description = "Allow MySQL from EC2"
  vpc_id      = aws_vpc.main.id

  ingress {
    description = "MySQL from EC2"

    from_port = 3306
    to_port   = 3306
    protocol  = "tcp"

    security_groups = [
      aws_security_group.web_sg.id
    ]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "rds-sg"
  }
}

########################################
# DB Subnet Group
########################################

resource "aws_db_subnet_group" "main" {
  name = "webapp-db-subnet-group"

  subnet_ids = [
    aws_subnet.private.id,
    aws_subnet.private_2.id
  ]

  tags = {
    Name = "webapp-db-subnet-group"
  }
}

########################################
# RDS Parameter Group (Optional)
########################################

resource "aws_db_parameter_group" "mysql8" {
  name   = "webapp-mysql8"
  family = "mysql8.0"

  parameter {
    name  = "character_set_server"
    value = "utf8mb4"
  }

  parameter {
    name  = "collation_server"
    value = "utf8mb4_unicode_ci"
  }
}

########################################
# RDS Instance
########################################

resource "aws_db_instance" "mysql" {

  identifier = "webapp-mysql"

  engine         = "mysql"
  engine_version = "8.0"

  instance_class = "db.t3.micro"

  allocated_storage     = 20
  max_allocated_storage = 100

  storage_type = "gp3"

  db_name  = "webappdb"
  username = var.db_username
  password = var.db_password

  publicly_accessible = false

  multi_az = false

  backup_retention_period = 7

  skip_final_snapshot = true

  deletion_protection = false

  db_subnet_group_name = aws_db_subnet_group.main.name

  vpc_security_group_ids = [
    aws_security_group.rds_sg.id
  ]

  parameter_group_name = aws_db_parameter_group.mysql8.name

  tags = {
    Name = "webapp-mysql"
  }
}