# Terraform Provider for MTN Cloud

Manage [MTN Cloud](https://console.cloud.mtn.ng) with Terraform: projects, MTN Networks and Routers,
security groups, instances, clusters, catalog services, Cypher secrets, automation, and users.

> Status: **pre-release** (0.13.x). Projects, networks, routers, instances, catalog services, shares,
> MOS, apps, load balancers, workflows, deployments and Docker clusters are built and tested live in a
> test tenant (latest pass 2026-11-03). Kubernetes clusters are built, but a healthy build waits on MTN
> Cloud; see `dev-docs/status.md`. Test before you rely on it.

## Use

```hcl
terraform {
  required_providers {
    mtncloud = {
      source  = "mtncloudng/mtncloud"
      version = "~> 0.13.0"
    }
  }
}

provider "mtncloud" {
  url          = "https://console.cloud.mtn.ng"
  access_token = var.mtncloud_access_token # or MTNCLOUD_API_TOKEN
}
```

**Coming from `jose-henry/mtncloud`** (versions up to 0.12.2)? Change `source` to
`"mtncloudng/mtncloud"`, run `terraform init -upgrade`, then
`terraform state replace-provider jose-henry/mtncloud mtncloudng/mtncloud`. The next `terraform plan`
shows no changes.

Credentials can come from environment variables instead: `MTNCLOUD_API_URL`, `MTNCLOUD_API_TOKEN`,
or `MTNCLOUD_API_USERNAME` + `MTNCLOUD_API_PASSWORD` + `MTNCLOUD_API_TENANT`. Never commit a
`terraform.tfvars` that holds a token. The `url` must be `https://`: the provider refuses `http://`.

A working starter is in [`examples/quickstart`](examples/quickstart). Every resource and data source
is documented in [`docs/`](docs).

## Develop

Requirements: Go (see `go.mod`), [golangci-lint v2](https://golangci-lint.run), Terraform, and Python 3.

```sh
make build       # bin/terraform-provider-mtncloud
make test        # unit and schema tests
make ci          # everything a pull request must pass
```

To try a local build, point Terraform at it with a `dev_overrides` block in `~/.terraformrc`
(`%APPDATA%\terraform.rc` on Windows):

```hcl
provider_installation {
  dev_overrides {
    "mtncloudng/mtncloud" = "/path/to/MTN-TERRAFORM-PROVIDER/bin"
  }
  direct {}
}
```

Design notes and decisions are in [`dev-docs/`](dev-docs).

## License

MIT. See [LICENSE](LICENSE). Derived from an MIT-licensed upstream provider; its notice is retained.
