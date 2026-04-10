#!/bin/bash
python -m venv .venv
source .venv/bin/activate
pip install --upgrade pip
pip install numpy pandas matplotlib scikit-learn jupyter torch torchvision torchaudio mlflow fastapi uvicorn pytest
echo "Setup complete. Run: source .venv/bin/activate && jupyter lab"
