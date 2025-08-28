.PHONY: help init plan apply destroy console

help:
	@echo "Available targets:"
	@echo "  init     - Initialize OpenTofu in the infra directory"
	@echo "  plan     - Run OpenTofu plan to preview changes"
	@echo "  apply    - Apply OpenTofu configuration"
	@echo "  destroy  - Destroy OpenTofu-managed infrastructure"
	@echo "  console  - Open OpenTofu console for debugging"

init:
	@echo "Initializing OpenTofu..."
	@cd infra && source .env && tofu init

plan:
	@echo "Planning infrastructure changes..."
	@cd infra && source .env && tofu plan

apply:
	@echo "Applying infrastructure changes..."
	@cd infra && source .env && tofu apply

destroy:
	@echo "Destroying infrastructure..."
	@cd infra && source .env && tofu destroy

console:
	@echo "Opening OpenTofu console..."
	@cd infra && source .env && tofu console