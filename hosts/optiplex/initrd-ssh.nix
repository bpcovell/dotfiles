{ config, lib, pkgs, ... }:
{
  boot.initrd.availableKernelModules = [ "e1000e" ];

  boot.initrd.systemd = {
    enable = true;
    network = {
      enable = true;
      networks."10-lan" = {
        matchConfig.Name = "eno1";
        networkConfig.DHCP = "yes";
        linkConfig.RequiredForOnline = "routable";
      };
    };
  };

  boot.initrd.network.ssh = {
    enable = true;
    port = 2222;
    hostKeys = [ "/etc/secrets/initrd/ssh_host_ed25519_key" ];
    authorizedKeys =
      map (k: ''command="systemctl default" ${k}'')
          config.users.users.bryan.openssh.authorizedKeys.keys;
  };
}