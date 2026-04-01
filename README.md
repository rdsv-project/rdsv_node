# rdsv_node

Aplicação principal da RDSV (Rede Distribuída de Serviços Voluntários).

Uma **umbrella application OTP** que contém toda a lógica de coordenação distribuída, gerenciamento de jobs, sistema de créditos, sincronização de estado e dashboard do voluntário. É o ponto de entrada do sistema — o voluntário executa este binário e tudo mais é iniciado e supervisionado por ele.

## Aplicações Internas

| App | Responsabilidade |
|-----|-----------------|
| `rdsv_core` | Supervisor tree raiz, ciclo de vida do nó, comunicação com sidecars Rust via Ports |
| `rdsv_jobs` | Job Manager com GenStage/Broadway, backpressure, distribuição e replicação |
| `rdsv_credits` | Credit Engine: saldo, decaimento temporal, taxas dinâmicas, persistência SQLite |
| `rdsv_sync` | Sincronização de estado via delta_crdt, registro distribuído via Horde |
| `rdsv_dashboard` | Phoenix LiveView servindo dashboard local em localhost, zero telemetria externa |
| `rdsv_monitor` | Agente de monitoramento do host: CPU, RAM, disco, rede, idle detection |

## Stack

- Elixir 1.17+ / OTP 27+
- Phoenix LiveView (dashboard)
- GenStage / Broadway (pipeline de jobs)
- Horde (registro distribuído)
- delta_crdt (sincronização de estado)
- Exqlite / SQLite (persistência de créditos)
- Mnesia (cache DHT e metadados)

## Estrutura

```
rdsv_node/
├── apps/
│   ├── rdsv_core/
│   ├── rdsv_jobs/
│   ├── rdsv_credits/
│   ├── rdsv_sync/
│   ├── rdsv_dashboard/
│   └── rdsv_monitor/
├── config/
├── mix.exs
└── README.md
```

## Relação com Outros Projetos

- Carrega `rdsv_crypto` como NIF (chamada direta via Rustler)
- Inicia e supervisiona `rdsv_network`, `rdsv_sandbox` e `rdsv_storage` como sidecars via Ports

## Status

Esqueleto inicial. Desenvolvimento começa na Fase 1.
