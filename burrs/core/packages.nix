{
  config,
  pkgs,
  inputs,
  pkgs-unstable,
  ...
}:
{
  programs.steam = {
    enable = true;
    remotePlay.openFirewall = true; # Open ports in the firewall for Steam Remote Play
    dedicatedServer.openFirewall = true; # Open ports in the firewall for Source Dedicated Server
    gamescopeSession.enable = true;
    extraCompatPackages = with pkgs; [
      proton-ge-bin
    ];
    # package = pkgs.millennium-steam.override {
    package = pkgs.steam.override {
      # package = inputs.millennium.packages.${pkgs.system}.default {
      extraEnv = {
        MANGOHUD = true;
        OBS_VKCAPTURE = true;
        # RADV_TEX_ANISO = 16;
      };
      extraLibraries =
        p: with p; [
          atk
        ];
    };
  };
  programs.gamemode.enable = true;
  programs.obs-studio = {
    enable = true;
    # enableVirtualCamera = true;
    # ^^ its fucking bait don't ever use this bullshit. it overrides modprobe holy bait fuck you virtual camera you wasted multiple hours
    plugins = with pkgs.obs-studio-plugins; [
      droidcam-obs
      waveform
      obs-shaderfilter
      wlrobs
      obs-backgroundremoval
      obs-pipewire-audio-capture
      obs-vaapi # optional AMD hardware acceleration
      obs-gstreamer
      obs-vkcapture
      obs-livesplit-one
      input-overlay
    ];
  };

  programs.waywall = {
    enable = true;
    config = {
      enableWaywork = true;
      programs = [
        inputs.mcsr-nixos.packages."x86_64-linux".ninjabrain-bot
      ];
      files = {
        eye_overlay = ../../resources/misc/waywall/overlay.png;
        oneshot_overlay = ../../resources/misc/waywall/oneshot-crosshair.png;
      };

      source = ../../resources/misc/waywall/init.lua;
    };
  };
  environment.systemPackages =
    with pkgs;
    [
      heroic
      lutris
      ddcutil
      # brave
      blender
      reaper
      vital
      mesa-demos
      # Eye candy
      terminaltexteffects
      cava
      mangohud
      wine64
      pipes
      cmatrix

      droidcam
      lshw # Installed for davincibox
      davinci-resolve
      steamtinkerlaunch
      # gowall
      ani-cli
      figlet
      audacious
      lsp-plugins
      (prismlauncher.override {
        additionalPrograms = [ ffmpeg ];

        jdks = [
          graalvmPackages.graalvm-ce
          zulu8
          zulu17
          zulu
          zulu25
        ];
      })
      lmms
      qsynth
      soundfont-ydp-grand
      soundfont-fluid
      sfizz
      x42-gmsynth
      gparted
      # handbrake
      drumgizmo
      reaper-sws-extension
      reaper-reapack-extension
      gale
      sqlite
      librsvg
      yamlfmt
      libstrangle
      itch
    ]
    ++ (with pkgs-unstable; [
      lunar-client
      mesa
      osu-lazer-bin
      # (tetrio-desktop.override { withTetrioPlus = true; }) # currently broken
    ]);
}
