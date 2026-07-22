# Project Setup & Quick Start


---

# Windows

## Quick Start

Run `start.ps1` from PowerShell using **dot-sourcing** (`. `) so that the virtual environment stays active in your current terminal session:

```powershell
. .\src\bootstrap\start.ps1
```

Once that finishes, run this to actually start the app

`python -m src.EMDRemember.ui`

Press escape to exit, if the scale looks weird, try adjusting the screen size settings in `config/EMDRemember.yaml`

You can also modify the message texts from here

---

## Troubleshooting: PowerShell Execution Policy

If PowerShell blocks execution with a message stating that *`script execution is disabled on this system`*, you need to adjust your PowerShell Execution Policy.

### Option 1: Temporary / Session-Based (Recommended)

This allows local scripts to run **only for your current PowerShell window** and will automatically reset when you close the window.

```powershell
Set-ExecutionPolicy -ExecutionPolicy Bypass -Scope Process

```

After running this command, invoke `. .\src\bootstrap\start.ps1` again.

---

### Option 2: Permanent Change (Current User)

This permanently enables execution of local scripts for your Windows user account across all PowerShell sessions. It does **not** require Administrator privileges.

```powershell
Set-ExecutionPolicy -ExecutionPolicy Bypass -Scope CurrentUser

```

> **Note on Execution Policies:**
> `RemoteSigned` allows locally created scripts (like those in this repository) to run without requiring a digital signature, while requiring downloaded scripts from the internet to be signed by a trusted publisher.

---

## Manual Activation

If you ever need to reactivate the virtual environment manually without re-running the bootstrap setup:

```powershell
.\.venv\Scripts\Activate.ps1

```

However, `start.ps1` is idempotent (meaning it does nothing if there's nothing to do), so you can generally just use it whenever you use the system

