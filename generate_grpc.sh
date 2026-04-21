#!/bin/bash
set -e

PROJECT_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROTO_FILE="${PROJECT_ROOT}/proto/pintrail/artifact/v1/artifact_service.proto"

ARTIFACT_OUTPUT_DIR="${PROJECT_ROOT}/pintrail/artifact/app/proto"
mkdir -p "${ARTIFACT_OUTPUT_DIR}"
echo "Generating gRPC code for artifact service..."
python -m grpc_tools.protoc \
  --proto_path="${PROJECT_ROOT}/proto" \
  --python_out="${ARTIFACT_OUTPUT_DIR}" \
  --grpc_python_out="${ARTIFACT_OUTPUT_DIR}" \
  "${PROTO_FILE}"

PORTAL_OUTPUT_DIR="${PROJECT_ROOT}/pintrail/portal/app/proto"
mkdir -p "${PORTAL_OUTPUT_DIR}"
echo "Generating gRPC code for portal service..."
python -m grpc_tools.protoc \
  --proto_path="${PROJECT_ROOT}/proto" \
  --python_out="${PORTAL_OUTPUT_DIR}" \
  --grpc_python_out="${PORTAL_OUTPUT_DIR}" \
  "${PROTO_FILE}"

echo "Generated files:"
find "${ARTIFACT_OUTPUT_DIR}" -name "*.py" -type f
find "${PORTAL_OUTPUT_DIR}" -name "*.py" -type f

echo "gRPC code generation completed successfully!"
