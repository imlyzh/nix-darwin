{ ... }:
{
  homebrew.enable = true;
  homebrew.taps = [
    "anomalyco/tap"
  ];
  # homebrew.formulae = [];
  homebrew.brews = [
    "opencode-v2"
  ];
  homebrew.casks = [
    # necessary
    "clash-verge-rev"
    "tailscale-app"
    "syncthing-app"

    # necessary for development
    "visual-studio-code"
    "ghostty"
    "iterm2"
    "firefox"

    # cover Apple’s mess
    "raycast"
    "rectangle"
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
    "github"
    "onyx"

    "chromium"

    "codex"
    "cherry-studio"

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
