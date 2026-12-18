# National team — Japan East

Additive account `national-team-japaneast`; existing US accounts are unchanged.

| Deployment | Version |
| --- | --- |
| gpt-6.3-astra | 2026-12-11 |
| gpt-6.2-astra | 2026-11-17 |
| gpt-6.2-sol | 2026-11-17 |

Each uses DataZoneStandard, capacity 100 (100,000 TPM), and pinned versions.
Inference stays within APAC, not necessarily Japan. Standard inference is usage-billed.
Existing national-team content filters and authentication defaults are retained.

Run `terragrunt run -- plan`, then apply the reviewed plan from this directory.
Use `terragrunt run -- output -raw account_endpoint` for the endpoint.
