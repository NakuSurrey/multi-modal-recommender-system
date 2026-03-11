"""
Multi-Modal Recommender System — nlp-worker Service
Placeholder — to be implemented in its respective phase.
"""

import time
import os

SERVICE_NAME = "nlp-worker"

def main():
    print(f"[{SERVICE_NAME}] Service initialized. Waiting for implementation...")
    print(f"[{SERVICE_NAME}] Environment: {os.getenv('ENVIRONMENT', 'development')}")
    while True:
        time.sleep(60)

if __name__ == "__main__":
    main()
