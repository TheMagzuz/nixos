{
  pkgs,
  lib,
  ...
}: {
  home = {
    sessionVariables."RUSTC_WRAPPER" = "${lib.getExe pkgs.sccache}";
    packages = [pkgs.sccache];
  };
}
