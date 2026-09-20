#!/bin/bash
# Script untuk switch dataset split dan ground truth files
# Usage: ./switch_split.sh 1_2_3

set -e

# Get split name from argument
SPLIT=$1

if [ -z "$SPLIT" ]; then
    echo "Usage: ./switch_split.sh <split>"
    echo "Example: ./switch_split.sh 1_2_3"
    echo ""
    echo "Available splits:"
    echo "  1_2_3  (Train: S1,S2 | Test: S3)"
    echo "  1_3_2  (Train: S1,S3 | Test: S2)"
    echo "  2_3_1  (Train: S2,S3 | Test: S1)"
    exit 1
fi

# Validate split
if [[ ! "$SPLIT" =~ ^(1_2_3|1_3_2|2_3_1)$ ]]; then
    echo "Error: Invalid split '$SPLIT'"
    echo "Must be one of: 1_2_3, 1_3_2, 2_3_1"
    exit 1
fi

echo "========================================"
echo "Switching to Split: QSLR2024_${SPLIT}"
echo "========================================"

# Paths
PROJECT_ROOT="/home/rajo/Documents/My Researchs/VAC_CSLR_QSLR_2_1"
DATASET_ROOT="/home/rajo/Documents/Dataset"
DATASET_SYMLINK="${PROJECT_ROOT}/dataset/QSLR2024"
SOURCE_GT_DIR="${PROJECT_ROOT}/evaluation/slr_eval/QSLR_${SPLIT}"

# Check if source ground truth directory exists
if [ ! -d "$SOURCE_GT_DIR" ]; then
    echo "Error: Ground truth directory not found: $SOURCE_GT_DIR"
    exit 1
fi

# Step 1: Change dataset symlink
echo ""
echo "[1/3] Updating dataset symlink..."
rm -f "$DATASET_SYMLINK"
ln -s "${DATASET_ROOT}/QSLR2024_${SPLIT}" "$DATASET_SYMLINK"
echo "✓ Dataset symlink: dataset/QSLR2024 -> QSLR2024_${SPLIT}"

# Step 2: Copy ground truth to evaluation/slr_eval/
echo ""
echo "[2/3] Copying ground truth files to evaluation/slr_eval/..."
cp "${SOURCE_GT_DIR}/QSLR2024-groundtruth-train.stm" "${PROJECT_ROOT}/evaluation/slr_eval/"
cp "${SOURCE_GT_DIR}/QSLR2024-groundtruth-dev.stm" "${PROJECT_ROOT}/evaluation/slr_eval/"
cp "${SOURCE_GT_DIR}/QSLR2024-groundtruth-test.stm" "${PROJECT_ROOT}/evaluation/slr_eval/"
cp "${SOURCE_GT_DIR}/train_info.npy" "${PROJECT_ROOT}/evaluation/slr_eval/"
cp "${SOURCE_GT_DIR}/dev_info.npy" "${PROJECT_ROOT}/evaluation/slr_eval/"
cp "${SOURCE_GT_DIR}/test_info.npy" "${PROJECT_ROOT}/evaluation/slr_eval/"
cp "${SOURCE_GT_DIR}/gloss_dict.npy" "${PROJECT_ROOT}/evaluation/slr_eval/"
cp "${SOURCE_GT_DIR}/info.csv" "${PROJECT_ROOT}/evaluation/slr_eval/"
cp "${SOURCE_GT_DIR}/frame_info.csv" "${PROJECT_ROOT}/evaluation/slr_eval/"
echo "✓ Ground truth copied to evaluation/slr_eval/"

# Step 3: Copy ground truth to preprocess/QSLR2024/
echo ""
echo "[3/3] Copying ground truth files to preprocess/QSLR2024/..."
cp "${SOURCE_GT_DIR}/QSLR2024-groundtruth-train.stm" "${PROJECT_ROOT}/preprocess/QSLR2024/"
cp "${SOURCE_GT_DIR}/QSLR2024-groundtruth-dev.stm" "${PROJECT_ROOT}/preprocess/QSLR2024/"
cp "${SOURCE_GT_DIR}/QSLR2024-groundtruth-test.stm" "${PROJECT_ROOT}/preprocess/QSLR2024/"
cp "${SOURCE_GT_DIR}/train_info.npy" "${PROJECT_ROOT}/preprocess/QSLR2024/"
cp "${SOURCE_GT_DIR}/dev_info.npy" "${PROJECT_ROOT}/preprocess/QSLR2024/"
cp "${SOURCE_GT_DIR}/test_info.npy" "${PROJECT_ROOT}/preprocess/QSLR2024/"
cp "${SOURCE_GT_DIR}/gloss_dict.npy" "${PROJECT_ROOT}/preprocess/QSLR2024/"
cp "${SOURCE_GT_DIR}/info.csv" "${PROJECT_ROOT}/preprocess/QSLR2024/"
cp "${SOURCE_GT_DIR}/frame_info.csv" "${PROJECT_ROOT}/preprocess/QSLR2024/"
echo "✓ Ground truth copied to preprocess/QSLR2024/"

echo ""
echo "========================================"
echo "✓ Successfully switched to Split: QSLR2024_${SPLIT}"
echo "========================================"
echo ""
echo "Dataset is now ready for:"
echo "  - Training"
echo "  - Evaluation"
echo "  - Ensemble inference"
echo ""
echo "Current configuration:"
echo "  Dataset:     QSLR2024_${SPLIT}"
if [ "$SPLIT" == "1_2_3" ]; then
    echo "  Train/Dev:   Signer 1, 2"
    echo "  Test:        Signer 3"
elif [ "$SPLIT" == "1_3_2" ]; then
    echo "  Train/Dev:   Signer 1, 3"
    echo "  Test:        Signer 2"
elif [ "$SPLIT" == "2_3_1" ]; then
    echo "  Train/Dev:   Signer 2, 3"
    echo "  Test:        Signer 1"
fi
echo ""
