output "instance_id" {
  value = aws_instance.web.id
}

output "ebs_volume_id" {
  value = aws_ebs_volume.data.id
}