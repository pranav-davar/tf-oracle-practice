terraform {
  required_providers {
    oci = {
      source  = "oracle/oci"
      version = "8.1.0"
    }
  }
}

provider "oci" {
  # Configuration options
  region           = var.region
  tenancy_ocid     = var.tenancy_ocid
  user_ocid        = var.user_ocid
  fingerprint      = var.fingerprint
  private_key_path = var.private_key_path
}

resource "oci_identity_compartment" "dev" {
  compartment_id = var.compartment_id
  description    = "Compartment for dev env"
  name           = "dev"
  enable_delete  = true
}

data "oci_objectstorage_namespace" "ns" {
  compartment_id = oci_identity_compartment.dev.compartment_id
}

resource "oci_objectstorage_bucket" "test_bucket" {
  compartment_id = oci_identity_compartment.dev.compartment_id
  name           = var.bucket_name
  namespace      = data.oci_objectstorage_namespace.ns.namespace
}

output "bucket_namespace" {
  value = data.oci_objectstorage_namespace.ns.namespace
}

output "object_storage_bucket_id" {
  value = oci_objectstorage_bucket.test_bucket.bucket_id
}