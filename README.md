# Remote Windows Lab

Projeto experimental para iniciar um runner Windows hospedado pelo GitHub Actions e permitir acesso remoto temporário por RDP através da rede privada Tailscale.

## Perfil inicial

- Runner: `windows-2025` (GitHub-hosted standard runner).
- Perfil esperado em repositório público: 4 vCPU e 16 GB de RAM; os recursos reais devem ser verificados em cada execução.
- Acesso remoto: RDP somente pela interface Tailscale, sem publicar a porta 3389 na Internet.
- Inicialização: manual, por `workflow_dispatch`.
- Persistência: a máquina é temporária. Dados locais desaparecem quando o job termina; use artefatos ou armazenamento externo para dados que precisem ser preservados.

## Segurança

O workflow não deve conter credenciais. Configure os segredos `TAILSCALE_AUTHKEY` e `RDP_PASSWORD` nas configurações do repositório antes de executar uma versão funcional.

Nunca compartilhe esses valores nos logs, commits ou mensagens.

## Estado

Estrutura inicial de documentação. A automação ainda não está pronta para uso.
