locals {
  vm_web_name = "${var.vm_web_name}-${var.a_zone}"
  vm_db_name  = "${var.vm_db_name}-${var.b_zone}"
}