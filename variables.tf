variable "lightsail_certificates" {
  description = <<EOT
Map of lightsail_certificates, attributes below
Required:
    - name
Optional:
    - domain_name
    - region
    - subject_alternative_names
    - tags
    - tags_all
EOT

  type = map(object({
    name                      = string
    domain_name               = optional(string)
    region                    = optional(string)
    subject_alternative_names = optional(set(string))
    tags                      = optional(map(string))
    tags_all                  = optional(map(string))
  }))
  validation {
    condition = alltrue([
      for k, v in var.lightsail_certificates : (
        v.subject_alternative_names == null || (alltrue([for x in v.subject_alternative_names : (length(x) >= 1 && length(x) <= 253) && (!can(regex("\\.$", x)))]))
      )
    ])
    error_message = "all of: must be between 1 and 253 characters; cannot end with a period"
  }
  # Note: 2 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

