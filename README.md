# kde-ink

Minimalist monochrome setup for KDE Plasma on Debian Trixie, including configurations for VSCodium, Bash Shell, and Vim.

## Structure

- `bash/.bashrc`: B&W setup to match the theme, includes some handy features from bash itself.
- `vim/.vimrc`: High Contrast setup with additional configs so it doesn't look barebones.
- `vscodium/settings.json`: Minimal setup with most clutters removed, most if not all settings have keybinds, and I prefer it this way.
- `kde/color-schemes`: Hard blend of B&W for theming of Plasma.
- `kde/aurorae/Windows10-light/decoration.svg | Windows10-lightrc`: A modified theme with slight modification to enable the border for the whole window.
- `kde/plasmoids/org.kde.plasma.kickoff/contents/ui/BasePage.qml`: Plasma's default application launcher. Modified to only show the favorite applications. Recommended to pair with KRunner, KDE's command launcher.

## Credits and Sources

- **Aurorae Window Decoration (`Windows10-light`)**: [windows10-kde-decoration](https://github.com/SourLemonJuice/windows10-kde-decoration)
- **Plasma Kickoff Launcher (`BasePage.qml`)**: KDE Plasma 6.3 upstream (`org.kde.plasma.kickoff`)
- **Icon Theme (`YAMIS`)**: [Yet Another Monochrome Icon Theme](https://github.com/googIyEYES/YAMIS)
- **Fonts**: [Poppins](https://fonts.google.com/specimen/Poppins), [ProFont](https://tobiasjung.name/profont/), Segoe UI (Can be copied from a Windows machine), and [Adobe Blank](https://github.com/adobe-fonts/adobe-blank)
- **Wallpaper**: [OneLinePinguin](https://github.com/Elagoht/OneLinePinguin)

