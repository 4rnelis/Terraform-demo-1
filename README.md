# Terraform demo

This project defines a small 3-layer Terraform architecture configuration using Microsoft Azure. It was developed with focus being specifically on the architecture and with a consideration of Azure free trial subscription limitations.

## Architecture

One virtual network, three subnets and two Linux virtual machines are used. 

- **Web tier**: a Linux VM in `web-subnet` with a public IP. This VM represents the internet-facing entry point and should host a web gateway such as NGINX.
- **Application and data tiers**: a single private Linux VM with one NIC in `app-subnet` and one NIC in `db-subnet`. This shared VM represents both the backend application logic and the data layer.

Traffic flow is modeled as:

`Internet -> Web tier -> app/db VM`

### Network layout

- VNet: `10.0.0.0/16`
- Web subnet: `10.0.1.0/24`
- App subnet: `10.0.2.0/24`
- DB subnet: `10.0.3.0/24`

### Security rules

Each subnet has its own NSG:

- **Web NSG** allows:
  - HTTP (80) from the internet
  - HTTPS (443) from the internet
  - SSH (22) from a configurable source CIDR
- **App NSG** allows:
  - TCP 8080 from the web subnet
  - SSH (22) from the web subnet
- **DB NSG** allows:
  - TCP 5432 from the app subnet
  - SSH (22) from the app subnet

This keeps the communication model simple, while taking into account the regional 2VM restriction.

## Design decisions

- **Azure Linux VMs are used for all tiers:** The choice to use 2 NICs in a single VM for App and DB is based on Azure free subscribtion limitation, while still preserving the three-tier network layout using separate subnets and NICs. If no such limitation would exist, it would be preferred to use 3VMs for maximum service decoupling.

- **Three-tier acrhitecture at network level:** Separate subnets are used for web, application and data layers, and each has its appropriate NSG. This makes the traffic paths explicit.

- **Only the infrastructure is provided:** Due to the scope of the project, all application data as well as platform services were excluded.

- **VM sizing is intentionally simplified:** Both VMs use the same configured `vm-size` to reduce complexity for the scale of the project. Although, in a production system, each VM should be sized accordingly to the workload at each layer.

## Assumptions

- Valid Azure Free-Trial Subscription or an upscaled plan.
- Azure authenticated locally, for example `az login`.
- Terraform installed.
- An SSH public key that can be supplied to the VMs.

## Files

- `provider.tf` - Terraform version and Azure provider
- `variables.tf` - input variables
- `network.tf` - resource group, virtual network, subnets
- `security.tf` - NSGs and subnet associations
- `main.tf` - public IP, NICs, and Linux VMs
- `outputs.tf` - useful outputs
- `terraform.tfvars` - input values

## How to initialize and run

1. Edit `terraform.tfvars` and replace the SSH key placeholder with a real public key. Replace `ssh_source_address_prefix` with local IP address.

2. Initialize Terraform:

```bash
terraform init
```

3. Review the execution plan:

```bash
terraform plan
```

4. Apply the configuration if needed:

```bash
terraform apply
```

## Notes

- The web VM has a public IP so it can act as the internet-facing entry point.

