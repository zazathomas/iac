# z3cyber.dev Cloudflare DNS

Terraform configuration for the `z3cyber.dev` Cloudflare zone and its DNS records.

The provider reads `CLOUDFLARE_API_TOKEN` from the environment. The token needs zone read/edit permissions for `z3cyber.dev`.

## Usage

```sh
cd /Users/zaza/Desktop/Projects/iac/cloudflare
export TF_VAR_cloudflare_account_id='your-cloudflare-account-id'
export TF_VAR_cloudflare_zone_id='your-z3cyber-dev-zone-id'
export CLOUDFLARE_API_TOKEN='...'
terraform login terrapod.z3cyber.dev
terraform init -migrate-state
terraform plan
terraform apply
```

State is stored in the `cloudflare` workspace on `https://terrapod.z3cyber.dev`. The zone import is declared in `zone.tf` and will run during `terraform apply`.

## Import existing DNS records

The import script is only needed when the records already exist in the new Cloudflare zone. For an empty zone, `terraform apply` creates the records from `records.tf`.

```sh
terraform apply -target=cloudflare_zone.this
./import-records.sh
terraform plan
```

The script requires `curl`, `jq`, and `TF_VAR_cloudflare_zone_id`. It imports records using addresses such as:

```sh
terraform import 'cloudflare_dns_record.this["a_apex"]' "$TF_VAR_cloudflare_zone_id/<dns-record-id>"
```

## Review before applying

- Create or verify the `z3cyber.dev` zone in Cloudflare and update the registrar to use its nameservers.
- Configure the `.dev` hostnames in Cloudflare Tunnel. DNS CNAMEs alone do not create tunnel routes.
- Generate new DKIM records for the new domain through the relevant mail providers. The old Cloudflare Email Routing DKIM public key should not be reused automatically.
- Recreate MX, SPF, and SMTP2GO records only if those services will handle mail for `z3cyber.dev`.
- Confirm that the copied A records and private-network records still point to the intended services.

SOA and apex NS records are omitted because Cloudflare manages them. TTL `1` keeps Cloudflare's automatic TTL setting.
