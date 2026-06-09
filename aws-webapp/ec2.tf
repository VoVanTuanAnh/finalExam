resource "aws_instance" "web" {

  ami           = "ami-01811d4912b4ccb26"
  instance_type = "t2.micro"

  subnet_id = aws_subnet.public.id

  vpc_security_group_ids = [
    aws_security_group.web_sg.id
  ]

  user_data = file("user-data.sh")

  tags = {
    Name = "web-server"
  }
}