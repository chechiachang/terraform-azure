terraform {
  source = "${get_repo_root()}/modules/ai_foundry"
}

include "root" {
  path = find_in_parent_folders()
}

locals {
  account_name    = "national-team-japaneast"
  rai_policy_name = "high-severity-filter-202504"
}

inputs = {
  name                = local.account_name
  location            = "japaneast"
  resource_group_name = "cc"
  kind                = "AIServices"
  sku_name            = "S0"

  custom_subdomain_name      = local.account_name
  dynamic_throttling_enabled = false

  account_identity = {
    type = "SystemAssigned"
  }

  project_management_enabled = true
  projects                   = {}

  # Global routing does not guarantee Japan-local inference.
  cognitive_deployments = {
    "gpt-6-astra" = {
      name                   = "gpt-6-astra"
      version_upgrade_option = "NoAutoUpgrade"
      model = {
        format  = "OpenAI"
        name    = "gpt-6-astra"
        version = "2026-09-03"
      }
      sku = {
        name     = "GlobalStandard"
        capacity = 5000
      }
      rai_policy_name = local.rai_policy_name
    }
    "gpt-6-luna" = {
      name                   = "gpt-6-luna"
      version_upgrade_option = "NoAutoUpgrade"
      model = {
        format  = "OpenAI"
        name    = "gpt-6-luna"
        version = "2026-09-22"
      }
      sku = {
        name     = "GlobalStandard"
        capacity = 5000
      }
      rai_policy_name = local.rai_policy_name
    }
    "gpt-6-sol" = {
      name                   = "gpt-6-sol"
      version_upgrade_option = "NoAutoUpgrade"
      model = {
        format  = "OpenAI"
        name    = "gpt-6-sol"
        version = "2026-09-22"
      }
      sku = {
        name     = "GlobalStandard"
        capacity = 5000
      }
      rai_policy_name = local.rai_policy_name
    }
    "gpt-6.1-sol" = {
      name                   = "gpt-6.1-sol"
      version_upgrade_option = "NoAutoUpgrade"
      model = {
        format  = "OpenAI"
        name    = "gpt-6.1-sol"
        version = "2026-09-29"
      }
      sku = {
        name     = "GlobalStandard"
        capacity = 5000
      }
      rai_policy_name = local.rai_policy_name
    }
    "gpt-6.1-terra" = {
      name                   = "gpt-6.1-terra"
      version_upgrade_option = "NoAutoUpgrade"
      model = {
        format  = "OpenAI"
        name    = "gpt-6.1-terra"
        version = "2026-10-26"
      }
      sku = {
        name     = "GlobalStandard"
        capacity = 5000
      }
      rai_policy_name = local.rai_policy_name
    }
    "gpt-6.2-astra" = {
      name                   = "gpt-6.2-astra"
      version_upgrade_option = "NoAutoUpgrade"
      model = {
        format  = "OpenAI"
        name    = "gpt-6.2-astra"
        version = "2026-11-17"
      }
      sku = {
        name     = "GlobalStandard"
        capacity = 5000
      }
      rai_policy_name = local.rai_policy_name
    }
    "gpt-6.2-sol" = {
      name                   = "gpt-6.2-sol"
      version_upgrade_option = "NoAutoUpgrade"
      model = {
        format  = "OpenAI"
        name    = "gpt-6.2-sol"
        version = "2026-11-17"
      }
      sku = {
        name     = "GlobalStandard"
        capacity = 5000
      }
      rai_policy_name = local.rai_policy_name
    }
    "gpt-6.3-astra" = {
      name                   = "gpt-6.3-astra"
      version_upgrade_option = "NoAutoUpgrade"
      model = {
        format  = "OpenAI"
        name    = "gpt-6.3-astra"
        version = "2026-12-11"
      }
      sku = {
        name     = "GlobalStandard"
        capacity = 5000
      }
      rai_policy_name = local.rai_policy_name
    }
  }

  rai_policies = {
    high202504 = {
      name             = local.rai_policy_name
      base_policy_name = "Microsoft.Default"
      mode             = "Asynchronous_filter"
      content_filters = [
        { name = "Hate", filter_enabled = true, block_enabled = true, severity_threshold = "High", source = "Prompt" },
        { name = "Sexual", filter_enabled = true, block_enabled = true, severity_threshold = "High", source = "Prompt" },
        { name = "Selfharm", filter_enabled = true, block_enabled = true, severity_threshold = "High", source = "Prompt" },
        { name = "Violence", filter_enabled = true, block_enabled = true, severity_threshold = "High", source = "Prompt" },
        { name = "Hate", filter_enabled = true, block_enabled = true, severity_threshold = "High", source = "Completion" },
        { name = "Sexual", filter_enabled = true, block_enabled = true, severity_threshold = "High", source = "Completion" },
        { name = "Selfharm", filter_enabled = true, block_enabled = true, severity_threshold = "High", source = "Completion" },
        { name = "Violence", filter_enabled = true, block_enabled = true, severity_threshold = "High", source = "Completion" }
      ]
    }
  }
}
