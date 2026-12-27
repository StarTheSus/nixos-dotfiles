{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    nil
    statix
  ];
}
