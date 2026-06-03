{ inputs, self, ... }: {

  flake.nixosConfigurations.virtnix = inputs.nixpkgs.lib.nixosSystem {
    modules = [ self.nixosModules.virtnix ];
  };

  # <=><=><=><=><=><=><=><=><=><=><=><=><=><=><=><=><=><=><=><=><=><=><=>
  flake.nixosModules.virtnix =

  # =====================================================================
  { config, pkgs, ... }:

  {
    imports = with self.nixosModules; [
      grub
      niri
      mainUser
      generalServices
      fonts
      i18n

      # /etc/nixos/hardware-configuration.nix # 「必要なこと！！」
      mnt/etc/nixos/hardware-configuration.nix # 「必要なこと！！」
    ];

    networking.hostName = "virtnix";

    mainUser.enable = true;

    nixpkgs.config.allowUnfree = true;

    system.stateVersion = "25.11"; # Avoid changing if unnecessary.

    nix.settings.experimental-features = [ "nix-command" "flakes"  ];
  };

  # =====================================================================
}
