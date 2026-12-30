# First-time setup

## Required GitHub Actions secrets

Open the repository Settings -> Secrets and variables -> Actions and add:

- `TAILSCALE_AUTHKEY`: a Tailscale auth key. Prefer a short-lived/ephemeral key and apply restrictive device tags/ACLs where your Tailscale setup supports them.
- `RDP_PASSWORD`: a unique strong password of at least 16 characters for the temporary `cloudrdp` account.

Do not put either value in source files, workflow inputs, screenshots, or logs.

## Tailscale access

The runner joins your tailnet using the official Tailscale GitHub Action. The Windows App should connect to the Tailscale IPv4 address printed in the workflow log, using username `cloudrdp`.

RDP is enabled on the Windows host firewall, but the project does not intentionally expose TCP 3389 to the public Internet. Access is intended to be through Tailscale only. Keep your tailnet ACLs restrictive.

## Start and stop

Run Actions -> Remote Windows Session -> Run workflow. Wait for the Tailscale connection and the connection details in the logs. Cancel the workflow to stop the temporary machine.

## Important limitations

This is a GitHub-hosted ephemeral runner, not a persistent cloud VM. It is destroyed when the job ends or times out. Files stored only on its local disk are lost. Export important files as workflow artifacts before ending the session.

The `windows-2025` label is expected to provide the public standard Windows runner profile (commonly 4 vCPU / 16 GB RAM), but the actual resources must be checked in each run with `core/check-machine.ps1`. GitHub may change runner images or capacity.
