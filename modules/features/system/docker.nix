{ self, inputs, ... }: {
    flake.nixosModules.docker = { pkgs, lib, config, ... }: {
        virtualisation.docker.enable = true;
        users.users.user.extraGroups = [ "docker" ];
    
        # Waydroid
        virtualisation.waydroid.enable = true;
    };
}