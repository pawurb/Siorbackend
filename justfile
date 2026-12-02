default:
    @just --list

# --- Production: delegated to the private infra repo (override its path with INFRA_DIR) ---
infra := env("INFRA_DIR", home_directory() / "Programming/infra")

# Upload and activate a production release
release:
    just -f {{infra}}/justfile release siorb

# Upload a production release without activating it
deploy:
    just -f {{infra}}/justfile deploy siorb

# Activate a production release (default: the newest uploaded)
activate release="":
    just -f {{infra}}/justfile activate siorb {{release}}

# Roll production back to the previous release
rollback:
    just -f {{infra}}/justfile rollback siorb

# List production releases (* = current)
releases:
    just -f {{infra}}/justfile releases siorb
