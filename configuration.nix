{ config, pkgs, inputs, ... }:
{
  nix.enable = false;
  nix.settings.experimental-features = [ "nix-command" "flakes" ];
  nix.settings.auto-optimise-store = true;
  nix.package = pkgs.nix;

  system.stateVersion = 6;
  system.primaryUser = "lyzh";

  users.users.lyzh = {
    name = "lyzh";
    home = "/Users/lyzh";
  };

  environment.systemPackages = with pkgs; [
    libiconv
    rustup
    age
    autossh
    gh
  ];
  environment.variables = {
    LIBRARY_PATH = "${pkgs.libiconv}/lib";
    
    CPATH = "${pkgs.libiconv}/include";
    
    LDFLAGS = "-L${pkgs.libiconv}/lib";
    CPPFLAGS = "-I${pkgs.libiconv}/include";
  };

  security.pam.services.sudo_local.touchIdAuth = true;

  system.defaults = {
    NSGlobalDomain.AppleShowAllExtensions = true;
    NSGlobalDomain.AppleShowAllFiles = true;
    NSGlobalDomain.NSDocumentSaveNewDocumentsToCloud = false;
    NSGlobalDomain.NSUseAnimatedFocusRing = false;
    hitoolbox.AppleFnUsageType = "Do Nothing";
    WindowManager = {
      EnableTiledWindowMargins = false;
    };
    controlcenter = {
      BatteryShowPercentage = true;
    };
    dock = {
      mru-spaces = false;
      appswitcher-all-displays = true;
      scroll-to-open = true;
    };
    finder = {
      FXDefaultSearchScope = "SCcf";
      FXPreferredViewStyle = "Nlsv"; # 默认使用列表视图 ("Nlsv": 列表, "icnv": 图标, "clmv": 分栏)
      FXEnableExtensionChangeWarning = false;
      _FXShowPosixPathInTitle = true; # 在标题栏显示完整路径
      _FXSortFoldersFirst = true;
      NewWindowTarget = "Home";
      ShowMountedServersOnDesktop = true;
      ShowPathbar = true;
      ShowStatusBar = true;
    };
    screencapture = {
      target = "clipboard"; # "file" "preview"
    };
  };
  system = {
    keyboard = {
      enableKeyMapping = true;
      remapCapsLockToEscape = true;
    };
  };

  fonts.packages = with pkgs; [
    noto-fonts
    noto-fonts-cjk-sans
    noto-fonts-cjk-serif
    sarasa-gothic  #更纱黑体
    lxgw-wenkai
    source-code-pro
    hack-font
    fira-code
    nerd-fonts.fira-code
    jetbrains-mono
  ];
}
