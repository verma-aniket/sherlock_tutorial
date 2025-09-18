#!/bin/bash
#SBATCH --job-name=demo
#SBATCH --partition=normal
#SBATCH --time=00:05:00
#SBATCH --cpus-per-task=2
#SBATCH --mem=4G
#SBATCH --output=logs/%x_%j.out
#SBATCH --error=logs/%x_%j.err

set -e
module purge
module load python/3.10.13

# optional: per-job venv to keep things clean
python -m venv .venv
source .venv/bin/activate
pip install -r requirements.txt --quiet

mkdir -p logs
python app.py