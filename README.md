# Log Archive Tool

A Bash CLI tool that compresses a log directory into a timestamped `.tar.gz` archive and records each operation to a log file.

Project #2 from the [roadmap.sh DevOps Projects](https://roadmap.sh/devops/projects) track.

## What it does

Runs from the command line, takes a log directory as an argument, and:

- Compresses the directory into a `.tar.gz` archive named `logs_archive_YYYYMMDD_HHMMSS.tar.gz`
- Stores the archive in `~/log-archives/`
- Add a timestamped entry to `~/log-archives/archive.log` recording each operation
- Validates input (missing argument, invalid path, unreadable directory) 

## Requires

- Linux
- Bash
- `tar`, `gzip`, `date` (standard on any Linux system)

## Usage

```bash
./log-archive.sh <log-directory>
```

Example:

```bash
./log-archive.sh /var/log
```

## Project reference

[roadmap.sh — Log Archive Tool](https://roadmap.sh/projects/log-archive-tool)
