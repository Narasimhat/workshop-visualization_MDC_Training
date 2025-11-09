#!/usr/bin/env bash
set -euo pipefail

# Downloads a handful of small, permissively licensed demo assets used across
# the workshop. Meshes live under demo-data/meshes and volumetric data under
# demo-data/volumes so each tool can point to a predictable path.

DATA_DIR="$(dirname "$0")/../demo-data"
MESH_DIR="$DATA_DIR/meshes"
VOLUME_DIR="$DATA_DIR/volumes"

mkdir -p "$MESH_DIR" "$VOLUME_DIR"

download() {
  local url="$1"
  local destination="$2"

  if [[ -f "$destination" ]]; then
    echo "✓ $destination already exists; skipping download."
    return
  fi

  echo "↓ Downloading $(basename "$destination")"
  curl -L --fail --silent --show-error "$url" --output "$destination"
}

# Classic Stanford bunny mesh (OBJ) hosted by Stanford CS.
download \
  "https://graphics.stanford.edu/~mdfisher/Data/Meshes/bunny.obj" \
  "$MESH_DIR/stanford-bunny.obj"

# Simple tetra mesh from VTK's public sample data (hosted via pyvista/vtk-data).
download \
  "https://raw.githubusercontent.com/pyvista/vtk-data/master/Data/cow.vtp" \
  "$MESH_DIR/cow.vtp"

# Head MRI volume from ITK examples (NRRD) ~9 MB, good for napari/ParaView demos.
download \
  "https://raw.githubusercontent.com/Kitware/ITKExamples/master/Input/Data/HeadMRVolume.nrrd" \
  "$VOLUME_DIR/head-mri.nrrd"

# Sample EM stack (TIFF) used in napari docs, handy for Pixel Patrol practice.
download \
  "https://downloads.imagej.net/samples/EM_stack.tif" \
  "$VOLUME_DIR/em-stack.tif"

echo
echo "Demo assets ready under $(realpath "$DATA_DIR")"
