#!/bin/bash
## Job name:
#SBATCH --job-name=blastn
#SBATCH --nodes 1
#SBATCH --cpus-per-task 4
#SBATCH --mem=25G                 
#SBATCH --partition=orion
#SBATCH -e slurm-%x_%j.err ##error file
#SBATCH --output=slurm-%x_%j.out

#################Main scripp##################

##Variables 

##Activate modules 
module purge                # Clean all modules
module load BLAST+          # Load the Samtools software
module list                 # List loaded modules


###Do some work:########
## For debuggin
echo "Hello" $USER
echo "my submit directory is:"
echo $SLURM_SUBMIT_DIR
echo "this is the job:"
echo $SLURM_JOB_ID\_$SLURM_ARRAY_TASK_ID
echo "I am running on:"
echo $SLURM_NODELIST
echo "I am running with:"
echo $SLURM_CPUS_ON_NODE "cpus"
echo "Today is:"
date

# defining variables 
query=$1 #the gene
subject=chromosome_11_sequence.fasta 
dir=/mnt/project/CWD_reindeer/maholmen_phd/PAPER3/blastn/
cd $dir

# do your job 
blastn -query $query.fa -subject $subject -out blastn.reindeer.$query.out -outfmt 7 

mv blastn.reindeer.$query.out results/

echo "I've done"
date
