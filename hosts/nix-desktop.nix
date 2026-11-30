{
  pkgs,
  config,
  inputs,
  lib,
  ...
}:
{
  imports = [
    ../system/basic.nix
    ../system/steamvr.nix
    ../system/nfs-client.nix
    ../system/bt-off.nix
    ../system/systemd-tailscale.nix
#    ../system/plasma.nix
    ../system/systemdboot.nix
    ../system/tailscale.nix
    ../system/containers.nix
    ../system/virtmanager.nix
    ../hardware/desktop.nix
    ../system/hyprland.nix
    #../system/qt.nix
    ../system/bluetooth.nix
    ../system/fonts.nix
    #../system/kernel-latest.nix
    ../system/kernel-zen.nix
    ../system/greetd.nix
    ../system/steam.nix
  ];
  home-manager = {
    extraSpecialArgs = { inherit inputs; };
    users.jcw = {
      imports = [
        ../home/home.nix
        ../home/bash.nix
        ../home/zsh.nix
        ../home/inhibit-hyprland.nix
        ../home/waybar2.nix
        ../home/hm-dconf.nix
      ];
      home.stateVersion = "24.11";
      wayland.windowManager.hyprland = {
	extraConfig = ''
	  hl.monitor({
            output = "DP-1",
            mode = "2560x1440@239.95799",
	    position = "0x0",
	    scale = 1,
            cm = "hdr",
	    bitdepth = 10,
	    vrr = 1,
	  })
	  hl.monitor({
            output = "DP-2",
	    mode = "3840x2160@59.99700",
	    position = "-170x-1080",
	    scale = 2,
	  })
	'';
#	   "$mod Alt, G, exec, hyprctl keyword monitor HDMI-A-1, disable " ];
#	  settings.workspace = [
#	    "2, m[1]"
#	  ];
	
      };
    };
  };
  #specialArgs = { inherit inputs; };
  system.stateVersion = "24.11";
  boot.loader.efi.efiSysMountPoint = lib.mkForce "/boot";

  networking.hostName = "nix-desktop";

  services.ratbagd.enable = true;

  users.users.jcw = {
    extraGroups = [
      "input"
      "dialout"
    ];
  };
  hardware.bluetooth.powerOnBoot = true; # powers up the default Bluetooth controller on boot
  hardware.bluetooth.enable = true; # enables support for Bluetooth
  programs.kdeconnect.enable = true;

  environment.systemPackages = with pkgs; [
    usbutils
    bazecor
    pciutils
    g810-led
    piper
    wine
    daggerfall-unity
  ];
  hardware = {
    steam-hardware.enable = true;
  };

  boot.extraModulePackages = with config; [ 
    pkgs.linuxPackages_zen.system76
    pkgs.linuxKernel.packages.linux_zen.xone #linux zen xone driver
    pkgs.linuxKernel.packages.linux_zen.xpadneo
    ];
  boot.extraModprobeConfig = ''
    options cfg80211 ieee80211_regdom=DE
  '';

  #boot.extraModulePackages = with config; [pkgs.linuxKernel.packages.linux_6_15.system76-io];
  hardware.xone.enable = true;
  #powerManagement = {
  #  enable = true;
  #  cpuFreqGovernor = "performance";
  #};
  nixpkgs.hostPlatform = "x86_64-linux";
}
