# Neovim Configuration Tutorial

A clean, personal Neovim setup for Linux focused on simplicity and productivity.

This guide walks you through installing everything from scratch, setting up the config, and getting productive quickly.

---

## What You’ll Need

Before starting, make sure you have:

- **Neovim** (latest stable recommended)
- **Git**
- A terminal that supports **Nerd Fonts**
- Basic familiarity with the terminal

Optional but recommended:

- A good terminal emulator (Alacritty, Kitty, WezTerm, or GNOME Terminal all work well)

---

## Step 1: Install a Nerd Font

Nerd Fonts add icons and special symbols that many Neovim plugins use. Without them, you’ll see broken characters.

### Install JetBrainsMono Nerd Font (recommended)

```bash
mkdir -p ~/.local/share/fonts
cd ~/.local/share/fonts

curl -fLo JetBrainsMono.tar.xz \
  https://github.com/ryanoasis/nerd-fonts/releases/latest/download/JetBrainsMono.tar.xz

tar -xf JetBrainsMono.tar.xz
rm JetBrainsMono.tar.xz

fc-cache -fv
```

After the font is installed:

1. Open your terminal’s settings
2. Change the font to **JetBrainsMono Nerd Font** (or `JetBrainsMono Nerd Font Mono`)
3. Restart the terminal

**Tip:** You can use any Nerd Font you like (FiraCode, Cascadia, Hack, etc.). Just replace the download URL accordingly.

---

## Step 2: Install vim-plug

vim-plug is a lightweight and fast plugin manager.

```bash
curl -fLo ~/.local/share/nvim/site/autoload/plug.vim --create-dirs \
  https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim
```

This creates the necessary directories and downloads the plugin manager.

---

## Step 3: Back Up Any Existing Config

If you already have a Neovim configuration, back it up so you don’t lose anything:

```bash
mv ~/.config/nvim ~/.config/nvim.backup
```

You can always restore it later with:

```bash
mv ~/.config/nvim.backup ~/.config/nvim
```

---

## Step 4: Install the Configuration

From the repository’s `neovim` directory, run:

```bash
mkdir -p ~/.config/nvim
cp init.vim ~/.config/nvim/
```

This places the main configuration file at the standard location Neovim looks for:

```text
~/.config/nvim/init.vim
```

---

## Step 5: Install Plugins

Open Neovim:

```bash
nvim
```

Inside Neovim, run:

```vim
:PlugInstall
```

vim-plug will download and install all the plugins defined in `init.vim`.  
Wait until it finishes, then quit with `:q`.

You can reopen Neovim afterward — everything should load automatically.

---

## Daily Usage

Just start Neovim as usual:

```bash
nvim
```

or open a specific file:

```bash
nvim myfile.py
```

Neovim will automatically load your configuration from `~/.config/nvim/init.vim`.

---

## Updating the Configuration

Whenever you change your config, keep the repository in sync:

```bash
cp ~/.config/nvim/init.vim .
```

Then commit the changes if you’re tracking them with Git.

---

## Troubleshooting Tips

| Problem | Solution |
| --------- | ---------- |
| Icons look broken | Make sure a Nerd Font is selected in your terminal |
| `:PlugInstall` fails | Check your internet connection and that `curl` works |
| Config not loading | Confirm the file is at `~/.config/nvim/init.vim` |
| Plugin errors | Run `:PlugClean` then `:PlugInstall` again |

---

## Useful Resources

- [Neovim Documentation](https://neovim.io/doc/)
- [vim-plug](https://github.com/junegunn/vim-plug)
- [Nerd Fonts](https://www.nerdfonts.com/)
