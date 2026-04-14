variable "region" {
  description = "The AWS region to create resources in"
  type        = string
  default     = "us-east-1"

}
variable "zone1" {
  description = "The availability zone to create resources in"
  type        = string
  default     = "us-east-1a"
}
variable "webuser" {
  default = "ubuntu"
}


variable "amiID" {
  type = map(any)
  default = {
    "us-east-1" = "ami-0ec10929233384c7f"
    "us-east-2" = "ami-07062e2a343acc423"
  }
}