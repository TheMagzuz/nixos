{
  config,
  pkgs,
  ...
}: {
  programs.gpg = {
    enable = true;
    homedir = "${config.xdg.dataHome}/gnupg";
    settings.keyserver = "hkps://keys.openpgp.org";
  };

  services.gpg-agent = {
    enable = true;
    enableNushellIntegration = true;
    pinentry.package = pkgs.pinentry-gnome3;
  };
  # required for pinentry-gnome3
  home.packages = [pkgs.gcr_4];

  programs.git.signing = {
    format = "openpgp";
    signByDefault = true;
  };
}
