{inputs, ...}: {
  imports = [
    inputs.luciole.nixosModules.defualt
  ]
  programs.luciole.enable = true;
}
