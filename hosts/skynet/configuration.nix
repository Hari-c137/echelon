{
  lib,
  pkgs,
  # inputs,
  ...
}: {
  imports = [
    ./hardware-configuration.nix
    ./../../mods/source.nix
    # inputs.ewm.nixosModules.default
  ];

  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  # programs.ewm = {
  #   enable = false;
  #   screencast.enable = true;
  # };

  networking = {
    hostName = "skynet";
    networkmanager = {
      enable = true;
    };
  };

  networking.nameservers = [
    "1.1.1.1#cloudflare-dns.com"
  ];

  services.resolved = {
    enable = true;
    dnssec = "true";
    domains = ["~."];
    dnsovertls = "true";
  };

  hardware.bluetooth.enable = true;

  time.timeZone = "Asia/Kolkata";
  nixpkgs.config.allowUnfree = true;

  users.users.x137 = {
    isNormalUser = true;
    extraGroups = [
      "wheel"
      "libvirtd"
      "networkmanager"
    ];
    packages = with pkgs; [
      tree
    ];
  };

  services.displayManager.ly.enable = true;
  services.gvfs.enable = true;
  programs.kdeconnect.enable = true;

  security.polkit.enable = true;
  security.sudo-rs = {
    enable = true;
  };

  programs.niri.enable = true;

  programs.appimage = {
    enable = true;
    binfmt = true;
  };

  services.hardware.openrgb = {
    enable = true;
    package = pkgs.openrgb-with-all-plugins;
    motherboard = "intel";
    server.port = 6742;
    startupProfile = "norgb.orp";
  };

  xdg.portal = {
    enable = true;
    xdgOpenUsePortal = true;
    extraPortals = [
      pkgs.xdg-desktop-portal-gtk # Necessary for many apps
      pkgs.xdg-desktop-portal-gnome
    ];
  };

  programs.nix-ld = {
    enable = true;
    libraries =
      (pkgs.steam-run.args.multiPkgs pkgs)
      ++ [
        pkgs.libgcrypt
        pkgs.pkgsi686Linux.libgcrypt
      ];
  };

  fonts.packages = with pkgs; [
    nerd-fonts.iosevka
  ];

  nix.settings = {
    extra-substituters = [
    ];
    experimental-features = [
      "nix-command"
      "flakes"
    ];

    substituters = ["https://cache.lantian.pub/lantian"];
    trusted-public-keys = ["lantian:WVGO7vsRMSEN+h7Lp7kv6SAmrkEXgUGbbXm7jMDjBuQ="];

    extra-trusted-public-keys = [
    ];
  };

  # nixpkgs.config = {android_sdk.accept_license = true;};

  programs.gpu-screen-recorder = {
    enable = true;
    ui.enable = true;
  };

  documentation.enable = false;

  environment.systemPackages = with pkgs; [
    (lib.hiPrio pkgs.uutils-coreutils-noprefix) # what could go wrong..?
    wl-clipboard
    usbutils
    icu
    xxhash
    # imhex
    gitu
    polkit_gnome
    rsclock
    gcc # voidbox
    python3
    nautilus
    # android-studio
    wget
    recomplauncher-unwrapped
    jdk21
    foot
    fastfetch
    # vscode-fhs
    mission-center
    tofi
    gnome-disk-utility
    # rustdesk
    nodejs
    ncdu
    scrcpy
    android-tools
    graphite
    qtscrcpy
    # spacetimedb
    pkgs.kdePackages.qttools
    nim
    nimble
    nph
    microfetch
    gnumake
    nvtop
    cmake
    rustdesk-flutter
    fuzzel # remove
    unzip # nonfreerepo
    curl
    # heroic # gaming
    pwvucontrol # audio
  ];

  system.stateVersion = "26.05";
}
