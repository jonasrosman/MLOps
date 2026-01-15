#!/bin/bash
set -euo pipefail
#SBATCH --job-name=first_test
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=2
#SBATCH --gpus-per-task=1
#SBATCH --mem=16G
#SBATCH --partition=gpu_course
#SBATCH --time=00:10:00
#SBATCH --output=output_%j.out
#SBATCH --error=error_%j.err
echo "Running on node: $(hostname)"
echo "Job ID: $SLURM_JOB_ID"
module load 2025
module load Python/3.13.1-GCCcore-14.2.0
source ~/venv/bin/activate
python ~/MLOps/test_job.py
echo "Job finished at: $(date)"
