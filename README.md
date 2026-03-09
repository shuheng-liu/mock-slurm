# Mock Slurm With Docker

This repository wraps a known-good Docker Slurm image so you can run a local mock cluster without building Slurm yourself.

Services:

- `mysql`
- `slurmdbd`
- `controller` (`slurmctld`)
- `cpu-worker` (`slurmd`)

## Requirements

- Docker
- Docker Compose (`docker compose`)

## Start the cluster

The first start will pull `giovtorres/slurm-docker-cluster:latest`.

```bash
docker compose up -d
docker compose ps
docker compose exec controller sinfo
docker compose exec controller scontrol ping
```

Expected `sinfo` output should show an idle `cpu` partition with node `c1`.

## Submit a test job

The sample batch script lives at `jobs/hello.slurm`.

```bash
docker compose exec controller sbatch /jobs/hello.slurm
docker compose exec controller squeue
docker compose exec controller sacct -j <jobid> --format=JobID,State,NodeList,ExitCode
```

When the job completes, its output will be written to `shared/hello.out` on the host.

## Tear it down

```bash
docker compose down
```

To also remove the database and generated Slurm state volumes:

```bash
docker compose down -v
```
