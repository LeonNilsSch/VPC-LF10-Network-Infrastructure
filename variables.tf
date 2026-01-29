variable "ami" {
  type = string
  default = "resolve:ssm:/aws/service/ami-amazon-linux-latest/al2023-ami-kernel-default-x86_64" # Replace with the desired AMI you want
}

variable "type_name" {
  default = "main"
}
