# erpnext-onedrive-backup

Daily automatic backup of every ERPNext / Frappe site on a server to OneDrive.
Each backup includes the database, site config, public files and private files.

```
ERP Backup/
└── <server>/
    └── <site>/
        └── <YYYY-MM-DD>/
            ├── ...-database.sql.gz
            ├── ...-site_config_backup.json
            ├── ...-files.tgz           (public files)
            └── ...-private-files.tgz   (private files)
```

## Install on a new server

On a server that already has it set up, run:

```bash
erp-onedrive-backup token
```

It prints one `curl ... | bash` line that already contains the OneDrive login.
Paste that line on the new server as the **frappe** user. Setup finishes on its own:
it installs rclone (no sudo needed), connects OneDrive and adds a daily cron job.

> The printed line contains your OneDrive token. Don't share it or commit it anywhere.

### First server ever

```bash
rclone authorize "onedrive"     # on any machine with a browser; log in with your Microsoft account
curl -fsSL https://raw.githubusercontent.com/Mohtashim-1/erpnext-onedrive-backup/main/install.sh \
  | ONEDRIVE_TOKEN='<paste the {...} token>' bash
```

## Commands

| Command | What it does |
|---|---|
| `erp-onedrive-backup run` | Back up all sites now (this is what cron runs) |
| `erp-onedrive-backup run <site>` | Back up one site now |
| `erp-onedrive-backup status` | Cron entry, last log lines, which sites were uploaded today |
| `erp-onedrive-backup token` | Print the install command for another server |
| `erp-onedrive-backup uninstall` | Remove the cron job |

Log: `~/logs/erp_onedrive_backup.log`

## Options

Set these before `bash` in the install command, e.g. `... | SERVER_NAME=client-a KEEP_DAYS=60 bash`

| Variable | Default | Meaning |
|---|---|---|
| `SERVER_NAME` | hostname | Folder name for this server in OneDrive |
| `BENCH_DIRS` | `~/frappe-bench` (auto-detected) | Bench path(s), space separated |
| `KEEP_DAYS` | `30` | Delete OneDrive backups older than this |
| `CRON_TIME` | `30 1 * * *` | When to run (server time) |
| `REMOTE_ROOT` | `ERP Backup` | Folder in OneDrive "My files" |

To update to the latest version, run the install line again. Existing OneDrive settings are kept.

## Restore

Download the date folder from OneDrive, then:

```bash
bench --site <site> restore <...-database.sql.gz> \
  --with-public-files <...-files.tgz> --with-private-files <...-private-files.tgz>
```
