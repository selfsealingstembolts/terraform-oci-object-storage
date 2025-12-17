output "bucket_name" {
  description = "Bucket name"
  value       = oci_objectstorage_bucket.this.name
}

output "bucket_access_type" {
  description = "Bucket access type"
  value       = oci_objectstorage_bucket.this.access_type
}

output "bucket_id" {
  description = "Bucket ID"
  value       = oci_objectstorage_bucket.this.id
}
