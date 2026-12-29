{ pkgs, ... }:

{
  services.fwupd.enable = true;
  services.dbus.enable = true;

  zramSwap.enable = true;
  programs.gnupg.agent.enable = true;
  security.polkit.enable = true;
  services.smartd.enable = true;

  # smartd non aggiunge smartctl al PATH utente
  environment.systemPackages = [ pkgs.smartmontools ];
}
