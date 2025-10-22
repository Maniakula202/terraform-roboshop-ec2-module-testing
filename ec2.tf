module "ec2_test_module" {
    source = "../terraform-aws-instance-module"
    ami_id = var.ami_id
    instance_type = var.instance_type
    sg_ids = var.sg_ids
    tags = var.tags
}

output "public_ip" {
    value = module.ec2_test_module.public_ip
}

output "private_ip" {
    value = module.ec2_test_module.private_ip
}

output "instance_id" {
    value = module.ec2_test_module.instance_id
}