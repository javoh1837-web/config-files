# VS Code Configuration Tutorial

A personal Visual Studio Code setup for Linux focused on a clean and productive editing experience.

This guide walks you through installing the configuration step by step.

---

## What You’ll Need

- Visual Studio Code installed on Linux
- A terminal
- Optional but recommended: any extensions your settings depend on

---

## Step 1: Locate the Settings File

VS Code stores user settings in this location:

```text
~/.config/Code/User/settings.json
```

You can also open it from inside VS Code:

1. Press `Ctrl + Shift + P`
2. Type **Preferences: Open User Settings (JSON)**
3. Press Enter

---

## Step 2: Back Up Existing Settings

Before replacing anything, create a backup so you can restore your previous setup if needed:

```bash
cp ~/.config/Code/User/settings.json ~/.config/Code/User/settings.json.backup
```

To restore later:

```bash
cp ~/.config/Code/User/settings.json.backup ~/.config/Code/User/settings.json
```

---

## Step 3: Install the Configuration

From the repository’s `vscode` directory, run:

```bash
mkdir -p ~/.config/Code/User
cp settings.json ~/.config/Code/User/
```

This places the new settings file in the correct location.

---

## Step 4: Apply the Changes

VS Code loads `settings.json` automatically when it starts.

If VS Code is already open:

- Close it completely and reopen it, **or**
- Run the command **Developer: Reload Window** from the Command Palette (`Ctrl + Shift + P`)

---

## Daily Usage

Just open VS Code as usual. Your custom settings will be applied automatically.

You can edit the settings anytime:

- Through the Settings UI (`Ctrl + ,`)
- Or by editing the JSON file directly

---

## Updating the Configuration

Whenever you change settings in VS Code and want to keep the repository in sync:

```bash
cp ~/.config/Code/User/settings.json .
```

Then commit the updated file if you’re tracking changes with Git.

---

## Important Notes

- These settings are intended for **Linux**.
- Some options may require specific extensions to work fully.
- Copying this configuration **overwrites** your existing `settings.json`.

---

## Troubleshooting

| Issue | Solution |
| ------- | ---------- |
| Settings not applying | Restart VS Code or reload the window |
| Missing features | Install the required extensions |
| Want to go back | Restore from the `.backup` file |
| Settings look wrong | Open `settings.json` and check for syntax errors |

---

## Resources

- [Visual Studio Code Documentation](https://code.visualstudio.com/docs)
- [User and Workspace Settings](https://code.visualstudio.com/docs/configure/settings)
