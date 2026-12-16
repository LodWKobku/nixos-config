{ self, inputs, ... }: {
  perSystem = { pkgs, lib, self', ... }: {
    packages.noctalia = inputs.wrapper-modules.wrappers.noctalia.wrap {
      inherit pkgs;
      runtimePkgs = [
        self'.packages.kitty
      ];
      settings = {
        theme = {
          mode = "dark";
          source = "community";
          community_palette = "Catppuccin Frappe Rosewater";
        };
      };
    };
  };
}