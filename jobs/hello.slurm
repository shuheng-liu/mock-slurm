#!/bin/bash
#SBATCH --job-name=hello
#SBATCH --partition=cpu
#SBATCH --ntasks=1
#SBATCH --output=/shared/hello.out

set -euo pipefail

echo "hello from $(hostname)"
echo "job id: ${SLURM_JOB_ID}"
date
