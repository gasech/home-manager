#!/usr/bin/env bash
set -e

echo "Configuring GNOME..."

# Disable dynamic workspaces and create 10 static workspaces
gsettings set org.gnome.mutter dynamic-workspaces false
gsettings set org.gnome.desktop.wm.preferences num-workspaces 10

# Super + 1-9: Switch workspace
for i in {1..9}; do
    gsettings set org.gnome.desktop.wm.keybindings \
        "switch-to-workspace-$i" "['<Super>$i']"
done

# Super + 0: Switch to workspace 10
gsettings set org.gnome.desktop.wm.keybindings \
    switch-to-workspace-10 "['<Super>0']"

# Super + Shift + 1-9: Move window to workspace
for i in {1..9}; do
    gsettings set org.gnome.desktop.wm.keybindings \
        "move-to-workspace-$i" "['<Super><Shift>$i']"
done

# Super + Shift + 0: Move window to workspace 10
gsettings set org.gnome.desktop.wm.keybindings \
    move-to-workspace-10 "['<Super><Shift>0']"

# Disable GNOME app-launch shortcuts
for i in {1..9}; do
    gsettings set org.gnome.shell.keybindings \
        "switch-to-application-$i" "[]"
done

# Input source switching
gsettings set org.gnome.desktop.wm.keybindings \
    switch-input-source "['<Shift>Alt_L']"

gsettings set org.gnome.desktop.wm.keybindings \
    switch-input-source-backward "['<Alt>Shift_L']"

echo ""
echo "GNOME configuration complete!"
echo ""
echo "Workspace shortcuts:"
echo "  Super + 1-9/0       -> Switch workspace"
echo "  Super + Shift + 1-9/0 -> Move window to workspace"
echo ""
echo "Keyboard layout shortcuts:"
echo "  Shift + Alt_L       -> Next input source"
echo "  Alt + Shift_L       -> Previous input source"
