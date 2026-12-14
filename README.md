# kde-ink

Minimalist monochrome setup for KDE Plasma on Debian Trixie, including configurations for VSCodium, Bash Shell, and Vim.

![kde-ink](images/kde-ink.png)

# VSCodium's Appearance

![vscodium](images/vscodium.png)

# Vim

![vim](images/vim.png)

# Plasma's modified application menu

![plasma-menu](images/plasma-menu.png)

## Structure

- `bash/.bashrc`: B&W setup to match the theme, includes some handy features from bash itself.
- `vim/.vimrc`: High Contrast setup with additional configs so it doesn't look barebones.
- `vscodium/settings.json`: Minimal setup with most clutters removed, most if not all settings have keybinds, and I prefer it this way.
- `kde/color-schemes`: Hard blend of B&W for theming of Plasma.
- `kde/aurorae/Windows10-light/decoration.svg | Windows10-lightrc`: A modified theme with slight modification to enable the border for the whole window.
- `kde/plasmoids/org.kde.plasma.kickoff/contents/ui/BasePage.qml`: Plasma's default application launcher. Modified to only show the favorite applications. Recommended to pair with KRunner, KDE's command launcher.
- `kde/plasmoids/workspace-window-count.plasmoid`: Custom plasmoid indicator for current applications that are opened.

## Credits and Sources

- **Aurorae Window Decoration (`Windows10-light`)**: [windows10-kde-decoration](https://github.com/SourLemonJuice/windows10-kde-decoration)
- **Plasma Kickoff Launcher (`BasePage.qml`)**: KDE Plasma 6.3 upstream (`org.kde.plasma.kickoff`)
- **Icon Theme (`YAMIS`)**: [Yet Another Monochrome Icon Theme](https://github.com/googIyEYES/YAMIS)
- **Fonts**: [Poppins](https://fonts.google.com/specimen/Poppins), [ProFont](https://tobiasjung.name/profont/), Segoe UI (Can be copied from a Windows machine), and [Adobe Blank](https://github.com/adobe-fonts/adobe-blank)
- **Wallpaper**: [OneLinePinguin](https://github.com/Elagoht/OneLinePinguin)

## What inspired this theming

- VSCodium: Heavily-inspired from [Hayyoth](https://hayyoth.org/)
- E-ink | 1-Bit-like appearance from [ORBIT](https://github.com/ORBIT-OS-Project/ORBIT)

## Improvements/Additions to be done

- Better color blend: as ironic as it sounds, there's still some inconsistencies with the color blends, mostly from plasma color scheme.
- Full dark mode: Contrary to the retinadestroyer3000, a dark theming shall be made, which I guess is just an inverted version of the colors. 
- Font options: Poppins is my best bet at the moment, there probably are better ones out there that would fit better as a system default font.

# What's not included yet (and why)

## Firefox Theme: surely a browser cannot match the theme right? 

![firefox](images/firefox.png)

Appearance wise, it's only set to light mode. Most modifications are onto the squared corners, force-disabling animations, and policies. I did not include this yet as I feel like there's more to be added. 

## tmux 

It's also themed, a lot similar to vim, but I'll keep it for now as I just started learning it as well. Definitely fun if you're also starting your selfhosted server/s.



