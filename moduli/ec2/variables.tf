variable "instance_type" {
  description = "Tipo di istanza EC2"
  type        = string
  default     = "t3.micro"
}

variable "sg_ids" {
  description = "Lista di Security Group ID"
  type        = list(string)  # TOLTO ← MESSO #
}

variable "key_name" {
  description = "Nome della Key Pair"
  type        = string
}

variable "subnet_id" {
  description = "ID della subnet"
  type        = string
}

variable "ami" {
  description = "AMI ID"
  type        = string
}

variable "tags" {
  description = "Tags per la risorsa"
  type        = map(string)
  default     = {}
}