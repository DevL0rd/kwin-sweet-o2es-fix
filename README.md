# KWin Sweet O2ES Fix

Workaround for Sweet Aurorae titlebars disappearing on Plasma Wayland.

This repo exists for the case where Sweet window decorations load, but then the titlebar or window decorations disappear, go transparent, or stop drawing correctly even though the window itself still exists.

## Symptoms

Search terms this is meant to catch:

- Sweet Aurorae missing titlebar
- Sweet window decoration disappears
- Plasma Wayland missing titlebar Sweet
- KWin Sweet titlebar invisible
- Aurorae titlebar transparent
- KDE titlebar disappears on hover
- Sweet window decorations vanish

Observed behavior in the broken state:

- Sweet Aurorae decoration is selected
- titlebar may appear briefly, then disappear
- repaint or hover can reveal the failure
- other decorations may work fine
- Sweet specifically is broken on this KWin/Mesa stack

## Root Cause

On the affected setup, KWin was taking an OpenGL path that produced errors like:

- `GL_INVALID_VALUE in glTexImage2D(internalFormat=GL_ALPHA)`
- `GL_INVALID_OPERATION in glTexSubImage2D(invalid texture level 0)`
- `GL_INVALID_OPERATION in glVertexAttribPointer(no array object bound)`
- `GL_INVALID_OPERATION in glDrawElements`

There was also repeated spam like:

- `kwin_scene_opengl: Updating ... shadow for linear texture`

Forcing KWin to use `O2ES` composition avoided that broken path and fixed the Sweet titlebar rendering issue.

## What It Does

Installs a Plasma session environment file that forces:

```sh
export KWIN_COMPOSE=O2ES
```

## Install

```sh
./install.sh
```

Then log out and back in.

## Uninstall

```sh
./uninstall.sh
```

Then log out and back in.

## Files

- Installed file: `~/.config/plasma-workspace/env/kwin-compose-o2es-workaround.sh`
- Optional backup of replaced file: `~/.config/plasma-workspace/env/kwin-compose-o2es-workaround.sh.bak`
