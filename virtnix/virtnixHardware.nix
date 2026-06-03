{ inputs, ... }: {

  flake.nixosModules.virtnixHardware =
# ========================================
  { config, lib, pkgs, modulesPath, ... }:
  
  {
    imports =
      [ (modulesPath + "/profiles/qemu-guest.nix") ];
  
    boot.initrd.availableKernelModules = [ "ahci" "xhci_pci" "virtio_pci" "sr_mod" "virtio_blk" ];
    boot.initrd.kernelModules = [ ];
    boot.kernelModules = [ "kvm-amd" ];
    boot.extraModulePackages = [ ];
  
    fileSystems."/" =
      { device = "/dev/disk/by-label/vm_nixos";
        fsType = "btrfs";
      };
  
    fileSystems."/boot" =
      { device = "/dev/disk/by-label/vm_boot";
        fsType = "vfat";
        options = [ "fmask=0022" "dmask=0022" ];
      };
  
    swapDevices = [ { device = "/dev/disk/by-label/vm_swap"; } ];
  
    nixpkgs.hostPlatform = lib.mkDefault "x86_64-linux";

    # hardware.cpu.amd.updateMicrocode = lib.mkDefault config.hardware.enableRedistributableFirmware;
  };

# ================================================
}
