import os
from pathlib import Path
from dotenv import load_dotenv

# Load backend environment variables from backend/.env
ENV_FILE = Path(__file__).parent / ".env"
load_dotenv(ENV_FILE)

# JWT configuration
SECRET_KEY = os.getenv(
    "SECRET_KEY",
    "change-this-secret-key-in-production"
)
ALGORITHM = os.getenv("ALGORITHM", "HS256")
ACCESS_TOKEN_EXPIRE_HOURS = int(
    os.getenv("ACCESS_TOKEN_EXPIRE_HOURS", "2")
)

# Database configuration
MONGODB_URI = os.getenv(
    "MONGODB_URI",
    "mongodb://localhost:27017/"
)
DB_NAME = os.getenv("DB_NAME", "smartpos")

# Server configuration
PORT = int(os.getenv("PORT", "8000"))
DEBUG = os.getenv("DEBUG", "True").lower() == "true"

# CORS configuration
DEFAULT_ALLOWED_ORIGINS = [
    "https://pos-system1-xivr.onrender.com",
    "http://localhost:5173",
    "http://localhost:3000",
    "http://127.0.0.1:5173",
    "http://127.0.0.1:3000",
]

ENV_ALLOWED_ORIGINS = os.getenv("ALLOWED_ORIGINS", "")

ALLOWED_ORIGINS = list(dict.fromkeys(
    DEFAULT_ALLOWED_ORIGINS
    + [
        origin.strip()
        for origin in ENV_ALLOWED_ORIGINS.split(",")
        if origin.strip()
    ]
))
