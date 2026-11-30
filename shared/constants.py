import os
from dotenv import load_dotenv

load_dotenv("../.env")

# Configuration
PROJECT_ID = os.getenv("GCP_PROJECT_ID", "local-project")
SUBSCRIPTION_NAME = os.getenv(
    "PUBSUB_SUBSCRIPTION",
    "file-uploaded-sub"
)

KAFKA_TOPIC = os.getenv(
    "KAFKA_TOPIC",
    "files-processing"
)

KAFKA_BOOTSTRAP_SERVERS = os.getenv(
    "KAFKA_BOOTSTRAP_SERVERS",
    "localhost:19092"
)
print("Essa são minhas variaveis:", KAFKA_BOOTSTRAP_SERVERS )

GCS_ENDPOINT = os.getenv(
    "STORAGE_EMULATOR_HOST",
    "http://localhost:8080"
)
GCP_PROJECT_ID=os.getenv("GCP_PROJECT_ID","local-project")
PUBSUB_EMULATOR_HOST=os.getenv("PUBSUB_EMULATOR_HOST", "localhost:8085")
PUBSUB_PROJECT_ID=os.getenv("PUBSUB_PROJECT_ID", "local-project")
PUBSUB_TOPIC=os.getenv("PUBSUB_TOPIC","file-uploaded")
PUBSUB_SUBSCRIPTION=os.getenv("PUBSUB_SUBSCRIPTION","file-uploaded-sub")
KAFKA_GROUP_ID=os.getenv("KAFKA_GROUP_ID","file-processing-group")
OUTPUT_DIR=os.getenv("OUTPUT_DIR","processed")
