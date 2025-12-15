#!/bin/bash
#SBATCH -A tdunn
#SBATCH --job-name="data"
#SBATCH --output="data.%j.out"
#SBATCH --partition=tdunn
#SBATCH -c 1
#SBATCH --mem 100000
#SBATCH -t 0-01
#SBATCH --export=ALL

. ~/.bashrc
source /work/yw789/miniconda3/etc/profile.d/conda.sh

num_sessions=${1}
eid=${2}

echo $TMPDIR

conda activate neds

cd ..

user_name=$(whoami)

python src/create_dataset.py --eid $eid \
                             --num_sessions $num_sessions \
                             --model_mode mm \
                             --mask_ratio 0.1 \
                             --mixed_training \
                             --base_path ./ \
                             --data_path /hpc/group/tdunn/$user_name/datasets

conda deactivate

cd script
