{
  programs.cargo = {
    enable = true;
    # don't actually install cargo, only use home-manager to configure it
    package = null;
    settings = {
      "global-min-publish-age" = "7 days";
    };
  };
}
