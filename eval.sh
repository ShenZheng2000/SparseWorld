# inf with pretrained checkpoints
# CUDA_VISIBLE_DEVICES=7 python tools/test.py \
#     --config configs/sparseworld/nuscenes-temporal/sparseworld-traj-finetune.py \
#     --checkpoint ckpts/epoch_56.pth \
#     --eval segm

# eval retrained model (epoch_64)
CUDA_VISIBLE_DEVICES=7 python tools/test.py \
    --config configs/sparseworld/nuscenes-temporal/sparseworld-traj-finetune.py \
    --checkpoint /scratch/$USER/work_dirs/sparseworld-traj-finetune/epoch_64.pth \
    --eval segm