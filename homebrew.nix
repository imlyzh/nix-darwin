{ ... }:
{
  homebrew.enable = true;
  # homebrew.formulae = [];
  homebrew.casks = [
    # necessary
    "clash-verge-rev"
    "tailscale-app"
    "syncthing-app"
    "keepassxc"

    # necessary for development
    "visual-studio-code"
    "ghostty"
    "firefox"

    # cover Apple’s mess
    "raycast"
    "keycastr"
    "stats"
    "keka"
    "appcleaner"
    "localsend"
    "squirrel-app"

    # improve life
    "iina"
    "vlc"
    # "mpv"
    "stolendata-mpv"
    "obs"
    "anki"
    "motrix"
    "zotero"
    "mumble"
    "syncplay"
    "balenaetcher"
    "grandperspective"
    "c0re100-qbittorrent" # qbittorrent-enhanced

    # "chatwise"
    "telegram"
    "steam"

    # optional
    "rustdesk"
    "moonlight"
    "github"
    "onyx"

    "chromium"

    "antigravity-cli"
    "codex"

    "zed"

    "spotify"
    "logseq"

    # "jetbrains-toolbox"
    # "obsidian"
    # "adguard"
  ];
  # homebrew.masApps = {};
  # homebrew.onActivation.upgrade = true;
}
