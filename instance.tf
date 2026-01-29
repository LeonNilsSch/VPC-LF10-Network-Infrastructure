resource "aws_instance" "sp-rf-main" {
  
  ami           = var.ami
  instance_type = var.instance_type
  subnet_id = aws_subnet.private.id
  vpc_security_group_ids = [ aws_security_group.web_sg.id ]
  associate_public_ip_address = false
  

  tags = {
    Name = var.instance_name
  }

  user_data = file("${path.module}/userdata.sh")

}


# NGINX Webserver
resource "aws_instance" "nginx-webserver" {
  
  ami           = var.ami
  instance_type = var.instance_type
  subnet_id = aws_subnet.dmz.id
  vpc_security_group_ids = [ aws_security_group.web_sg.id ]
  associate_public_ip_address = true
  
  tags = {
    Name = "sp-rf-webserver"
  }

  user_data = file("${path.module}/userdata.sh")

}

# Radiu Server
resource "aws_instance" "radius-server" {
    
    ami           = var.ami
    instance_type = var.instance_type
    subnet_id = aws_subnet.internal.id
    vpc_security_group_ids = [ aws_security_group.radius_sg.id ]
    associate_public_ip_address = false
    
    tags = {
        Name = "radius-server"
    }
    
    user_data = file("${path.module}/userdata.sh")
    
    }

# RP Client 
resource "aws_instance" "rp-client" {
    
    ami           = var.ami
    instance_type = var.instance_type
    subnet_id = aws_subnet.client.id
    vpc_security_group_ids = [ aws_security_group.rp_client_sg.id ]
    associate_public_ip_address = false
    
    tags = {
        Name = "rp-client"
    }
    
    user_data = file("${path.module}/userdata.sh")
    
    }
