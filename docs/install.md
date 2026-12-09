
# Environment Setup

This project uses **CUDA 11.8** and recommends **venv** for environment management. 


**a. Create a virtual environment**
```
cd SparseWorld
python3.9 -m venv env
source env/bin/activate
```

**Conda** is also completely feasible, with only the difference being in the creation of the environment.
```
conda create -p /scratch/$USER/envs/sparseworld python=3.9 -y   # env on node-local /scratch
conda activate /scratch/$USER/envs/sparseworld
export PIP_CACHE_DIR=/scratch/$USER/pip_cache                   # keep pip cache off /home
module load cuda-11.8                                           # sets PATH (nvcc) and CUDA_PATH
```

**b. Download and compile some core packages**
```
pip install torch==2.0.1 torchvision==0.15.2 torchaudio==2.0.2 --index-url https://download.pytorch.org/whl/cu118
# pip install -v -e .
pip install "setuptools<70"
pip install -v -e . --no-build-isolation
pip install mmcv-full==1.7.2 -f https://download.openmmlab.com/mmcv/dist/cu118/torch2.0/index.html 
pip install torch-scatter==2.1.2 -f https://data.pyg.org/whl/torch-2.0.0+cu118.html
pip install -r requirements.txt
cd mmdet3d/models/sparsedetectors/csrc
python setup.py build_ext --inplace
```