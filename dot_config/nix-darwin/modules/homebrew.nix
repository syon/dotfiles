{ ... }:
{
  homebrew = {
    enable = true;
    onActivation.autoUpdate = true;
    onActivation.cleanup = "none";

    taps = [
      "nikitabobko/tap"
      "sheprd-labs/tap"
    ];

    brews = [
      "awscli"
      # コンテナの実行環境。docker の CLI とプラグイン、キーチェーンの認証は別の formula に分かれている。
      "colima"
      "docker"
      "docker-buildx"
      "docker-compose"
      "docker-credential-helper"
      "flyctl"
      "herdr"
      # nixpkgs の mise は aarch64-darwin のバイナリキャッシュに無く、
      # 毎回ソースからのフルビルド（大量の rustc）になるため Homebrew から入れる。
      "mise"
      # Mac のキャッシュ掃除。dearmac の mise タスク（mole:*）から呼ぶ。
      "mole"
    ];

    casks = [
      "1password"
      "1password-cli"
      "nikitabobko/tap/aerospace"
      "brave-browser"
      "chrome-remote-desktop-host"
      "claude"
      "clipy"
      "discord"
      "dropbox"
      "gcloud-cli"
      "github" # GitHub Desktop
      "google-chrome"
      "ghostty"
      "google-japanese-ime"
      "hammerspoon"
      "karabiner-elements"
      "obsidian"
      "podman-desktop" # Colima のコンテナを見る GUI
      "popclip"
      "sheprd-labs/tap/sheprd"
      "sourcegit"
      "the-unarchiver"
      "visual-studio-code"
    ];

    masApps = {
      "LINE" = 539883307;
      "OneDrive" = 823766827;
    };
  };
}
