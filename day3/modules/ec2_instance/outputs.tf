output "public-ip-address" {
  value = aws_instance.myinstance.public_ip
}