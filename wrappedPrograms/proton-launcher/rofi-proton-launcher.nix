{ self, inputs, ... }: {
    perSystem = { pkgs, lib, self', ... }: {
        packages.rofi-proton-launcher = inputs.wrapper-modules.wrappers.rofi.wrap {
            inherit pkgs;
            settings = {
                modi = "drun";
                show-icons = true;
                hover-select = true;
                me-select-entry = "";
                me-accept-entry = "MousePrimary";
            };
            theme = "${./style-6.rasi}"; 
        };
    };
}