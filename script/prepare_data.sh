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
source /hpc/home/yw789/miniconda3/etc/profile.d/conda.sh

echo $TMPDIR

cd ..

conda activate neds

num_sessions=${1:-1}  # Default to 1 if not provided
eid=${2:-"None"}      # Default to "None" if not provided

user_name=$(whoami)
base_path=/hpc/group/tdunn/$user_name/datasets

if ! [[ "$num_sessions" =~ ^[0-9]+$ ]]; then
    echo "Error: num_sessions must be an integer"
    exit 1
fi

if [ "$num_sessions" -eq 1 ]; then
    echo "Download data for single session"
    if [ "$eid" = "None" ]; then
        echo "Error: eid must be provided for single session"
        exit 1
    fi
else
    echo "Download data for multiple sessions"
    eid="None"
fi

python src/prepare_data.py --n_sessions $num_sessions \
                           --eid $eid \
                           --base_path $base_path

conda deactivate

cd script
