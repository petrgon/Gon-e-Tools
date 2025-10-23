from datetime import datetime
import os
from pathlib import Path
import sys
from constants import APP_DIR

def tlog(componentName, text):
    timestamp = datetime.now().strftime("%d-%m-%Y %H:%M:%S")
    return (f'[{timestamp}] [{componentName}]: {text}\n')

def resource_root() -> Path:
    if getattr(sys, "frozen", False):
        return Path(sys._MEIPASS)

    return Path(__file__).resolve().parents[2]

def exe_dir() -> Path:
    if getattr(sys, "frozen", False):
        return Path(sys.executable).resolve().parent
    
    return Path.cwd()

def resource_path(rel: str | Path) -> Path | None:
    p = resource_root() / rel
    return p if p.exists() else None