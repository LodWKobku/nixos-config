{ self, inputs, ... }: {
    flake.nixosModules.utils = { pkgs, lib, config, ... }: {
        environment.systemPackages = with pkgs; [
            gparted
            self.packages.${pkgs.stdenv.hostPlatform.system}.qdirstat
            pear-desktop
            vlc
            gnome-clocks
            # Proton
            # proton-vpn # Temperary disabled becouse of build errors
            proton-pass
            protonmail-desktop
        ];
    };
}