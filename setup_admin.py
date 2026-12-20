"""Secure CLI script to initialize the first Administrator account.

Reads ADMIN_FULL_NAME, ADMIN_USERNAME, ADMIN_EMAIL, ADMIN_PHONE, and ADMIN_PASSWORD
from environment/.env if provided, or prompts interactively using getpass (hidden input).
No password is ever hardcoded in source code.
"""

from __future__ import annotations

import getpass
import os
import sys

from authentication.auth_service import AuthError, create_admin_account
from config.settings import load_config
from database.connection import DatabaseConnectionError, test_connection


def main() -> int:
    print("=" * 64)
    print("Smart Maintenance System - Secure Admin Account Setup")
    print("=" * 64)

    load_config()
    ok, msg = test_connection(include_database=True)
    if not ok:
        print(f"\n[ERROR] {msg}")
        print("Please run init_database.bat first after configuring .env.")
        return 1

    full_name = os.getenv("ADMIN_FULL_NAME", "").strip()
    username = os.getenv("ADMIN_USERNAME", "").strip()
    email = os.getenv("ADMIN_EMAIL", "").strip()
    phone = os.getenv("ADMIN_PHONE", "").strip()
    password = os.getenv("ADMIN_PASSWORD", "")

    if not full_name:
        full_name = input("Admin Full Name [System Administrator]: ").strip() or "System Administrator"
    if not username:
        username = input("Admin Username [admin]: ").strip() or "admin"
    if not email:
        email = input("Admin Email: ").strip()
    if not phone:
        phone = input("Admin Phone (optional): ").strip()

    if not password:
        print("\nPassword requirements: at least 8 characters, with letters and numbers.")
        password = getpass.getpass("Admin Password (hidden): ")
        confirm = getpass.getpass("Confirm Admin Password (hidden): ")
        if password != confirm:
            print("\n[ERROR] Passwords do not match. Aborting.")
            return 1

    try:
        admin = create_admin_account(
            full_name=full_name,
            username=username,
            email=email,
            password=password,
            phone=phone,
        )
    except (AuthError, DatabaseConnectionError) as exc:
        print(f"\n[ERROR] {exc}")
        return 1

    print("\n[SUCCESS] Administrator account created securely!")
    print(f"  User Code : {admin['user_code']}")
    print(f"  Username  : {admin['username']}")
    print(f"  Email     : {admin['email']}")
    print("\nPassword was hashed with bcrypt and stored securely.")
    print("You can now run run.bat (or `python main.py`) to launch the application.")
    return 0


if __name__ == "__main__":
    sys.exit(main())
