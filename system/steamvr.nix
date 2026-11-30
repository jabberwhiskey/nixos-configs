{lib, pkgs, config, inputs, ... }:
{
  home-manager.users.jcw = {
    xdg.configFile."openxr/1/active_runtime.json".text = ''
      {
         "file_format_version": "1.0.0",
          "runtime": {
          "VALVE_runtime_is_steamvr": true,
          "library_path": "home/jcw/.local/share/Steam/steamapps/common/SteamVR/bin/linux64/vrclient.so",
          "name": "SteamVR"
          }
      }
      '';
  };
  services.wivrn.enable = true;
  environment.systemPackages = with pkgs; [
    wayvr
  ];
}
