#!/bin/bash

# set install paths
CALVADOS_ENV=/scratch/$USER/conda_envs/calvados/
CALVADOS_GIT=/scratch/$USER/calvados.git
OLDDIR=$(pwd)

# clean previous environment
rm -rf $CALVADOS_ENV

# source conda
echo "sourcing conda"
source /software/ncbr/softrepo/python/miniconda-uv/python-312/x86_64/para/etc/profile.d/conda.sh

# prepare new environment
echo "preparing environment"
conda create -p $CALVADOS_ENV python=3.13
conda activate $CALVADOS_ENV
conda install -c conda-forge openmm=8.2.0 openmmforcefields jupyterlab matplotlib numpy openmm-setup

# install calvados
echo "installing calvados"
git clone https://github.com/KULL-Centre/CALVADOS.git $CALVADOS_GIT
cd $CALVADOS_GIT
pip install -e .
cd $OLDDIR


