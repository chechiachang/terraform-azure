# National team — Japan East

All eight available GPT-6 models; versions pinned in `terragrunt.hcl`.
Each uses GlobalStandard, capacity 5,000 (5 million TPM), billed by usage.
Global routing does not guarantee Japan-local or APAC inference.
Existing content filters and authentication defaults remain.

Reduce the four matching East US 2 deployments to 5,000 units first:
their 10,000-unit global quotas are shared across regions.

Run `terragrunt run -- plan`, then apply the reviewed plan.
Endpoint: `terragrunt run -- output -raw account_endpoint`.
