{pkgs, inputs, ...}: {
  environment.systemPackages =  [ inputs.recomplauncher.packages.${pkgs.stdenv.hostPlatform.system}.default ];
}
