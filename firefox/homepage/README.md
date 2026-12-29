# Firefox Custom Homepage Tutorial

A simple, minimal personal homepage for Mozilla Firefox that loads instantly from a local file.

This guide shows you how to set it up in just a few minutes.

---

## What You’ll Need

- Mozilla Firefox
- A terminal
- The `index.html` file from this repository

No web server or extra software is required — everything runs from a local file.

---

## Step 1: Copy the Homepage File

Create a folder for the homepage and copy the file into it:

```bash
mkdir -p ~/Desktop/firefox/home
cp index.html ~/Desktop/firefox/home/
```

You can place the file anywhere you like. Just remember the full path for the next step.

**Suggested location:**

```text
~/Desktop/firefox/home/index.html
```

---

## Step 2: Configure Firefox

1. Open Firefox.
2. Go to the homepage settings by typing this in the address bar:

   ```text
   about:preferences#home
   ```

3. Under **Homepage and new windows**, select **Custom URLs…**.
4. Enter the full path to your file:

   ```text
   file:///home/USERNAME/Desktop/firefox/home/index.html
   ```

   Replace `USERNAME` with your actual Linux username.

   **Quick way to get your username:**

   ```bash
   whoami
   ```

5. Click **Save**.

---

## Step 3: Test It

- Click the **Home** button in the toolbar, or
- Open a new window (`Ctrl + N`)

Your custom homepage should now appear.

---

## Daily Usage

Every time you open a new window or click the Home button, Firefox will load your local homepage.

To edit the page later, just open `index.html` in any text editor, make your changes, and reload the page in Firefox (`Ctrl + R` or `F5`).

---

## Folder Structure

```text
homepage/
├── index.html      ← The homepage itself
└── README.md       ← This guide
```

---

## Important Notes

- This is a **local file** — no internet or server is needed.
- Changes to `index.html` appear as soon as you reload the page.
- The path must start with `file:///` (three slashes).
- Make sure the path is correct and the file exists, otherwise Firefox will show an error.

---

## Troubleshooting

| Problem | Solution |
| --------- | ---------- |
| Page doesn’t load | Double-check the `file:///` path and username |
| Blank page | Make sure `index.html` is in the correct folder |
| Changes not showing | Hard refresh with `Ctrl + Shift + R` |
| Want a different location | Move the file and update the path in Firefox settings |

---

## Resources

- [Firefox Support](https://support.mozilla.org/)
- [Firefox Settings](about:preferences)
