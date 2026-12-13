# Right Click Tools

Adds Open CMD here, Open PowerShell here, Copy Path and Take Ownership to the Windows right-click menu.

## Features

- Open CMD here (folders and folder background)
- Open PowerShell here
- Copy Path for files, folders and the current folder
- Take Ownership for files and folders (asks for admin when used)
- Clean one-click uninstall

## Usage

1. Double-click `Right_Click_Tools.bat`.
2. Choose `1` to install (or `2` to remove everything).
3. Right-click any file or folder. On Windows 11 click **Show more options**.

## Requirements

- Windows 10 or 11 (most tools also work on Windows 7/8)
- PowerShell (included with Windows)
- No administrator rights needed

## Safety

- Only adds entries for the current user (no admin needed to install). Nothing system-wide is changed.
- A copy of the script is kept in `%LocalAppData%\RightClickTools` and removed on uninstall.
- Take Ownership changes permissions on what you click. Use it only on your own files.

## Troubleshooting

| Problem | Fix |
|---|---|
| Items not visible | Windows 11 hides them under **Show more options**. Restart Explorer if they still do not appear. |
| Open PowerShell here fails | Folder names containing a single quote (') are not supported for this entry. |

## License

MIT
