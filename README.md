# Pre-commit Setup Instructions

This guide will help you install and configure **pre-commit hooks** automatically using the provided `setup-precommit.sh` script. The script works on **Linux, macOS, and Windows Git Bash**.

## 1️⃣ Prepare the script (Linux/macOS)

1. Make the script executable:

```bash
chmod +x git/hooks/setup-precommit.sh
```

2. Run the script:

```bash
./git/hooks/setup-precommit.sh
```

The script will:
- Detect your operating system.
- Install `pre-commit` if it is not already installed (via `apt` for Linux or `brew` for macOS).
- Verify that `.pre-commit-config.yaml` exists in the project root.
- Clean the pre-commit cache, install hooks, and update them to the latest version.

## 2️⃣ For Windows (Git Bash)

1. Open **Git Bash** in the project directory.
2. Run the script:

```bash
bash git/hooks/setup-precommit.sh
```

- The script will detect Windows and attempt to install `pre-commit` using Python/pip if it is not installed.
- Make sure Python 3 and pip are installed.

## 3️⃣ Verify installation

After running the script, you can test the hooks by adding a file and committing:

```bash
git add example.txt
git commit -m "test commit"
```

- If there are hardcoded secrets or other configured hooks, pre-commit will automatically detect them and block the commit.

## 4️⃣ Notes

- Ensure that `.pre-commit-config.yaml` exists in the **project root**.
- For any issues with permissions, use `sudo` on Linux/macOS if necessary.
- On Windows, ensure the Python Scripts folder (`%USERPROFILE%\AppData\Roaming\Python\Scripts`) is added to your PATH.