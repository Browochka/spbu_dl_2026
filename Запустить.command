#!/bin/zsh
set -e
cd "$(dirname "$0")"
if [[ -x .venv/bin/python ]]; then
    source .venv/bin/activate
elif [[ -x ../../work/env/bin/python ]]; then
    source ../../work/env/bin/activate
else
    echo "Создайте окружение по инструкции START.md"
    exit 1
fi
python -m jupyterlab --ServerApp.default_url=/lab/tree/notebooks
