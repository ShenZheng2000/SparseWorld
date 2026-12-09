# train from scratch (run in tmux on a GPU node); --work-dir overrides the script's /data3 default
# bash ./tools/dist_train.sh \
#     ./configs/sparseworld/nuscenes-temporal/sparseworld-traj-finetune.py \
#     8 \
#     --work-dir /scratch/$USER/work_dirs/sparseworld-traj-finetune

# resume from latest checkpoint (comment out the block above, uncomment below)
bash ./tools/dist_train.sh \
    ./configs/sparseworld/nuscenes-temporal/sparseworld-traj-finetune.py \
    8 \
    --work-dir /scratch/$USER/work_dirs/sparseworld-traj-finetune \
    --resume-from /scratch/$USER/work_dirs/sparseworld-traj-finetune/latest.pth