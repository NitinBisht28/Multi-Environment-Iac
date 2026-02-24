# dev infra
module "dev-infra" {
    source = "./Infra-app"
    env = "dev"
    bucket_name = "ni3-infra-app-bucket"
    instance_count = 1
    instance_type = "t2.micro"
    ec2_ami_id = "ami-019715e0d74f695be" #ubuntu
    hash_key = "studentID"
}

module "staging-infra" {
    source = "./Infra-app"
    env = "stg"
    bucket_name = "ni3-infra-app-bucket"
    instance_count = 1
    instance_type = "t2.small"
    ec2_ami_id = "ami-019715e0d74f695be" #ubuntu
    hash_key = "studentID"
}

module "prod-infra" {
    source = "./Infra-app"
    env = "prod"
    bucket_name = "ni3-infra-app-bucket"
    instance_count = 2
    instance_type = "t2.medium"
    ec2_ami_id = "ami-019715e0d74f695be" #ubuntu
    hash_key = "studentID"
}