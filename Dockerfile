# Use the pre-built image that already has flux1-dev-fp8
FROM runpod/worker-comfyui:5.1.0-flux1-dev

# Download your LoRAs (only 2 downloads, ~80MB total)
RUN comfy model download \
    --url https://huggingface.co/makar14051999/manoflife/resolve/main/manoflife.safetensors \
    --relative-path models/loras \
    --filename manoflife.safetensors

RUN comfy model download \
    --url https://huggingface.co/makar14051999/corgiv2/resolve/main/corgiv2.safetensors \
    --relative-path models/loras \
    --filename corgiv2.safetensors
