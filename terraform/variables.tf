/**** **** **** **** **** **** **** **** **** **** **** ****
Prefix is here to emulate a required naming convention.
**** **** **** **** **** **** **** **** **** **** **** ****/
variable "prefix" {
  default = "csdo1010"
}

/**** **** **** **** **** **** **** **** **** **** **** ****
Default tags used to determine the identity and meta-data 
for the deployment. 
**** **** **** **** **** **** **** **** **** **** **** ****/

variable "tags" {
  type = map(any)

  default = {
    Organization = "YorkU"
    Keep         = "True"
    Owner        = "Student"
    Region       = "US-EAST-1"
    Purpose      = "Lab07"
    Environment  = "Dev"
  }
}

variable "region" {
  type = string

  default = "us-east-1"
}