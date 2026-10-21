# razer-blade Configuration - Preset-Based
# Generated using: just new-host razer-blade laptop
{ lib, pkgs, ... }:

{
  imports = [
    ./hardware-configuration.nix
    ../common.nix
    # ../../modules/presets
    ../../modules/core
    ../../modules/desktop
    ../../modules/hardware
    ../../modules/development
  ];

  # System identification
  networking.hostName = "razer-blade";

  modules = {
    # Use laptop preset
    # presets = {
    #   enable = true;
    #   preset = "laptop";
    # };
    desktop = {
      audio.enable = true;
      hyprland.enable = true;
      waybar.enable = true;
    };

    hardware.detection = {
      enable = true;
      autoOptimize = true; # Apply hardware-specific optimizations
      profile = null; # Auto-detect: "minimal", "balanced", "high-performance"

      reporting = {
        enable = true;
        logLevel = "info";
      };
    };

    # hardware.power-management = {
    #   enable = true;
    #   profile = "desktop";
    # };

    development.git.enable = true;
  };

  users.users.th3g3ntl3man = {
    isNormalUser = true;
    description = "The Gentleman";
    extraGroups = [
      "wheel"
      "networkmanager"
      "audio"
      "video"
    ];
    group = "users";
  };

  home-manager.users.th3g3ntl3man = import ./home.nix;
  # Host-specific customizations (override preset defaults)
  # Example:
  environment.systemPackages = with pkgs; [
    neovim
    yazi
    git
    zellij
    curl
    wget
    tree
  ];
  # services.myservice.enable = true;

  # Host-specific hardware configuration
  # Most hardware is auto-detected by the preset

  # Timezone (adjust for your location)
  time.timeZone = lib.mkDefault "Europe/Madrid";

  system.stateVersion = "26.05";
}
