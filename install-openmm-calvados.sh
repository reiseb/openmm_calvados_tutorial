#!/bin/bash

# set install paths
CALVADOS_ENV=/scratch/$USER/conda_envs/calvados/
CALVADOS_GIT=/scratch/$USER/calvados.git
OLDDIR=$(pwd)

# clean previous environment
rm -rf $CALVADOS_ENV

# source conda
source /software/ncbr/softrepo/devel/anaconda3/2022.05/x86_64/para/bin/activate

# prepare new environment
conda env create python=3.13 -p $CALVADOS_ENV
conda activate $CALVADOS_ENV
conda install -c conda-forge openmm=8.2.0 openmmforcefields jupyterlab matplotlib numpy

# install calvados
git clone https://github.com/KULL-Centre/CALVADOS.git $CALVADOS_GIT
cd $CALVADOS_GIT
pip install -e .
cd $OLDDIR


