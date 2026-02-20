# Tire Watertank MBGV2

This repository is intended for students and contains:

- `get-mosquito-2.sh`: a helper script that downloads the dataset archives (`flight-*.tgz`) from the UFRJ server.
- `xml/`: **CVAT XML** annotation files containing **only** the classes required for this dataset subset:
  - `tire`
  - `watertank`

The expected workflow is: **download the dataset using the script and then replace the dataset’s original annotations with the XML files from this repository’s `xml/` folder.**

---

## 1) Download the dataset

### Requirements
You need an environment with:
- `bash`
- `wget`

Recommended setups:
- Linux / macOS
- Windows using WSL (Ubuntu)

Check if `wget` is installed:

```bash
wget --version
````

If `wget` is not installed:

* Ubuntu/WSL:

  ```bash
  sudo apt-get update
  sudo apt-get install -y wget
  ```

### Run the script

From the repository root:

```bash
chmod +x get-mosquito-2.sh
./get-mosquito-2.sh
```

The script creates a local `database/` folder and downloads the `flight-*.tgz` files into it.

---

## 2) Extract the `.tgz` archives

After downloading:

```bash
cd database
tar -xvf flight-*.tgz
```

If multiple archives were downloaded, you can extract them all:

```bash
for f in flight-*.tgz; do
  tar -xvf "$f"
done
```

---

## 3) Replace the dataset annotations with the XML files from this repository

The `xml/` folder in this repository contains CVAT XML annotations filtered to include **only**:

* `tire`
* `watertank`

### What you must do

1. Locate the annotation directory in the extracted dataset (the folder that contains the CVAT `.xml` files, e.g., `annotations-xml/` or similar).
2. Copy the files from this repository’s `./xml/` folder into the dataset annotation folder.
3. **Overwrite** the existing XML files.

Example (adjust the destination path to your machine):

```bash
cp -vf ./xml/*.xml /path/to/extracted/dataset/annotations-xml/
```

If you prefer a non-forcing copy (may prompt or fail depending on settings):

```bash
cp -v ./xml/*.xml /path/to/extracted/dataset/annotations-xml/
```

After this step, the dataset will use the annotations needed for the class experiments (`tire` and `watertank`).

---

## Repository structure

* `get-mosquito-2.sh` — downloads dataset archives (`flight-*.tgz`)
* `xml/` — CVAT XML annotations for `tire` and `watertank`

```
```
