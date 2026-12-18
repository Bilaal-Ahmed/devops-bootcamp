# Verified Bash Backup and Restore Lab

## Overview

This lab demonstrates Bash-based backup automation on Ubuntu Linux.

The script creates a compressed `.tar.gz` archive, extracts it into a
temporary restore directory, and compares the restored files with the
original source. The final archive is published only after successful
verification.

## Objectives

-   Automate directory backups using Bash.
-   Create compressed archives using `tar`.
-   Handle directory paths containing spaces.
-   Validate command-line arguments and directory paths.
-   Verify backups through a temporary restore.
-   Compare original and restored files using `diff`.
-   Apply restrictive default permissions using `umask 077`.

## Project Structure

``` text
devops-bootcamp/
├── scripts/
│   └── backup-verified.sh
└── backups-lab/
    ├── README.md
    ├── source with spaces/
    │   ├── app/
    │   │   └── index.html
    │   └── config/
    │       └── app.conf
    └── backups with spaces/
        └── backup.*.tar.gz
```

## Technologies and Tools

-   Ubuntu Linux
-   Bash
-   GNU tar
-   diff
-   realpath
-   mktemp
-   Git and GitHub

## Backup Script

**Script location:** `scripts/backup-verified.sh`

The script accepts two arguments:

1.  `SOURCE` --- existing directory to back up.
2.  `DEST` --- existing directory where the archive will be stored.

### Usage

Run from the repository root:

``` bash
./scripts/backup-verified.sh \
  "backups-lab/source with spaces" \
  "backups-lab/backups with spaces"
```

## Backup Workflow

1.  Validate that exactly two non-empty arguments are provided.
2.  Check that both paths are existing directories.
3.  Resolve absolute paths using `realpath`.
4.  Reject identical source and destination directories.
5.  Reject a destination located inside the source directory.
6.  Create a temporary archive in the destination directory.
7.  Extract the archive into a temporary restore directory.
8.  Compare the original and restored directories using `diff -r`.
9.  Publish the final `.tar.gz` archive only after successful
    verification.
10. Clean up temporary files and directories on exit.

## Verification and Error Handling

The script uses:

``` bash
set -Eeuo pipefail
umask 077
```

These settings provide stricter error handling and restrictive default
permissions for newly created files.

### Input Validation Tests

The following invalid-input scenarios were tested:

  Test case                              Expected result
  -------------------------------------- -----------------
  Missing source directory               Exit code 2
  Source and destination are identical   Exit code 2
  Destination is inside source           Exit code 2
  Missing command-line arguments         Exit code 2

### Backup Verification

The script performs an internal restore test:

-   Creates the compressed archive.
-   Extracts it into a temporary directory.
-   Compares extracted content against the original source.
-   Publishes the archive only if the comparison succeeds.

Successful output:

``` text
Backup verified successfully.
Archive: /path/to/backup.tar.gz
```

A failed archive creation, extraction, or comparison prevents the
archive from being published as a verified backup.

## Manual Restore Test

First, identify a generated archive:

``` bash
find "backups-lab/backups with spaces" \
  -maxdepth 1 -type f -name 'backup.*.tar.gz'
```

Then extract it, replacing `ARCHIVE_NAME` with the actual filename:

``` bash
mkdir -p /tmp/manual-restore

tar -xzf "backups-lab/backups with spaces/backup.ARCHIVE_NAME.tar.gz" \
  -C /tmp/manual-restore \
  --no-same-owner
```

Compare the restored files with the source:

``` bash
diff -r \
  "backups-lab/source with spaces" \
  /tmp/manual-restore
```

No output from `diff -r` indicates that the directories match.

## Important Notes

-   Source and destination directories must already exist.
-   Paths containing spaces must be quoted.
-   Generated archives use restrictive permissions because of
    `umask 077`.
-   Temporary files and restore directories are cleaned up by the
    script.
-   Archive extraction and comparison provide verification, but do not
    replace off-site backups or a complete disaster-recovery strategy.
-   Generated backup archives should generally remain separate from
    source-code commits.

## Learning Outcomes

This lab provided practical experience with:

-   Writing reusable Bash automation.
-   Validating command-line input.
-   Handling filesystem paths safely.
-   Creating compressed backups.
-   Performing restore verification.
-   Comparing directory contents.
-   Managing temporary resources.
-   Using Git for version control.

## Environment

-   **Operating System:** Ubuntu Linux
-   **Cloud Platform:** AWS EC2
-   **Repository:**
    [Bilaal-Ahmed/devops-bootcamp](https://github.com/Bilaal-Ahmed/devops-bootcamp)
