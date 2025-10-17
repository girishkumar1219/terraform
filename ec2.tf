 resource "aws_instance" "terraform" {
  ami           = "ami-09c813fb71547fc4f"
  instance_type = "t2.micro"
  vpc_security_group_ids = [aws_security_group.allow-all.id]

  tags = {
    Name = "terraform"
    Terraform = true          
  }
}

resource "aws_security_group" "allow-all" {
  name        = "allow-all"
  description = "Terraform inbound and outbound traffic"
 

  egress {
    from_port        = 0  # from_port/to_port allowing both
    to_port          = 0
    protocol         = "-1"  # all protocols
    cidr_blocks      = ["0.0.0.0/0"]  # internet 
    
  }

  ingress {
    from_port        = 0  # from_port/to_port allowing both
    to_port          = 0
    protocol         = "-1"  # all protocols
    cidr_blocks      = ["0.0.0.0/0"]  # internet 
    
  }  

  
  tags = {
    Name = "allow-all"
  }
}