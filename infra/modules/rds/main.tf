# db subnet group for RDS instance

resource "aws_db_subnet_group" "this" {

  name = "${var.environment}-db-subnet-group"

  subnet_ids = var.private_subnet_ids

  tags = {
    Name = "${var.environment}-db-subnet-group"
  }

}

# security group for RDS instance

resource "aws_security_group" "rds" {

  name = "${var.environment}-rds-sg"

  vpc_id = var.vpc_id

  ingress {

    from_port = 5432

    to_port = 5432

    protocol = "tcp"

    security_groups = [
      var.ecs_security_group_id
    ]

  }

  egress {

    from_port = 0

    to_port = 0

    protocol = "-1"

    cidr_blocks = ["0.0.0.0/0"]

  }

}

# create the database

resource "aws_db_instance" "this" {

  identifier = "${var.environment}-postgres"

  engine = "postgres"

  engine_version = "16"

  instance_class = var.db_instance_class

  allocated_storage = 20

  username = "postgres"

  password = "Password123!"

  db_name = "hoteldb"

  db_subnet_group_name = aws_db_subnet_group.this.name

  vpc_security_group_ids = [
    aws_security_group.rds.id
  ]

  publicly_accessible = false

  skip_final_snapshot = true

  backup_retention_period = var.backup_retention_period

  deletion_protection = var.deletion_protection

}