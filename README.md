# velq-demo-service-one

> **Simulation status: Platform Aligned**
> This repository is part of the [Velq demo environment](https://github.com/Velq-dev/velq-demo-docs). It represents a service that follows all platform standards.

## What this repo represents

`service-one` is an example of a **well-aligned service** in the organization. It correctly follows all platform engineering standards:

| Practice | Status |
|----------|--------|
| CI/CD pipeline | ✅ `.github/workflows/deploy.yml` |
| Code ownership | ✅ `CODEOWNERS` defined |
| Infrastructure as code | ✅ `infra/` with Terraform |
| Module adoption | ✅ Uses shared modules from `velq-demo-terraform-modules` |
| No secrets in source control | ✅ `.env` is in `.gitignore` |
| Containerized | ✅ `Dockerfile` present |

## Architecture

- **Runtime**: Node.js 20 / Express
- **Deployment**: AWS ECS Fargate (via platform module)
- **Networking**: VPC with private subnets (via platform module)
- **Infrastructure**: Defined in `infra/` using shared Terraform modules

## Infrastructure

Infrastructure is managed via Terraform in the `infra/` directory. It consumes reusable modules from the shared module registry:

```
infra/
├── main.tf      # Uses module "vpc" and module "ecs_service" from velq-demo-terraform-modules
├── variables.tf
└── outputs.tf
```

Module sources:
- `github.com/Velq-dev/velq-demo-terraform-modules//modules/vpc`
- `github.com/Velq-dev/velq-demo-terraform-modules//modules/ecs_service`

## Local development

```bash
npm install
npm run dev
```

## Deploy

Deployments are automated via GitHub Actions on every push to `main`. See `.github/workflows/deploy.yml`.

## Expected Velq behavior

Velq should **not** raise any issues for this repository. It should be recognized as a reference implementation.
