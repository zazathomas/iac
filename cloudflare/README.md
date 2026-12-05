# z3cyber.dev Cloudflare DNS

Terraform configuration for the `z3cyber.dev` Cloudflare zone and its DNS records.

The provider reads `CLOUDFLARE_API_TOKEN` from the environment. The token needs zone read/edit permissions for `z3cyber.dev`.

## Usage

```sh
cd /Users/zaza/Desktop/Projects/iac/cloudflare
export TF_VAR_cloudflare_account_id='your-cloudflare-account-id'
export CLOUDFLARE_API_TOKEN='...'
terraform login terrapod.z3cyber.dev
terraform init
terraform plan
terraform apply
```

State is stored in the `cloudflare` workspace on `https://terrapod.z3cyber.dev`. Use that workspace so Terraform can find the zone and DNS records it already manages.

## Review before applying

- Create or verify the `z3cyber.dev` zone in Cloudflare and update the registrar to use its nameservers.
- Configure the `.dev` hostnames in Cloudflare Tunnel. DNS CNAMEs alone do not create tunnel routes.
- Generate new DKIM records for the new domain through the relevant mail providers. The old Cloudflare Email Routing DKIM public key should not be reused automatically.
- Recreate MX, SPF, and SMTP2GO records only if those services will handle mail for `z3cyber.dev`.
- Confirm that the copied A records and private-network records still point to the intended services.

SOA and apex NS records are omitted because Cloudflare manages them. TTL `1` keeps Cloudflare's automatic TTL setting.
