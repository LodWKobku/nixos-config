{ self, inputs, ... }: {
    perSystem = { pkgs, lib, self', ... }: {
        packages.labwc = inputs.wrapper-modules.wrappers.labwc.wrap {
            inherit pkgs;
            runtimePkgs = [
                self'.packages.noctalia
            ];
            fonts = [
                pkgs.cascadia-code
                pkgs.open-sans
            ];
            cursor = {
                path = "${pkgs.oreo-cursors-plus}/share/icons";
                theme = "oreo_pink_cursors";
                size = 30;
            };
            configFiles = {
                autostart = [
                    "${lib.getExe pkgs.swaybg} -i ${pkgs.nixos-artwork.wallpapers.nineish-catppuccin-frappe}/share/backgrounds/nixos/nix-wallpaper-nineish-catppuccin-frappe.png" # Background
                    (lib.getExe pkgs.networkmanagerapplet) # Network Managment
                    (lib.getExe self'.packages.noctalia)
                ];
                "rc.xml".content = ''
                    <?xml version="1.0" ?>
                    <labwc_config>
                    <keyboard>
                        <default />
                        <!-- W - super -->
                        <!-- C - CTRL -->
                        <!-- A - Alt -->
                        <!-- S - Shift -->
                        <keybind key="C-l">
                            <action name="Execute" command="${lib.getExe self'.packages.rofi} -show run" />
                        </keybind>
                    </keyboard>
                    <snapping>
                        <range inner="40" outer="40" />
                        <overlay enabled="yes">
                            <delay inner="100" outer="100" />
                        </overlay>
                    </snapping>
                    <theme>
                        <font place="ActiveWindow">
                            <name>OpenSans</name>
                            <size>10</size>
                            <slant>normal</slant>
                            <weight>normal</weight>
                        </font>
                        <font place="MenuItem">
                            <name>OpenSans</name>
                            <size>11</size>
                            <slant>normal</slant>
                            <weight>normal</weight>
                        </font>
                    </theme>
                    </labwc_config>
                    '';
                "menu.xml".content = ''
                    <?xml version="1.0" ?>
                    <openbox_menu>
                        <menu id="root-menu" label="">
                            <item label="Terminal"><action name="Execute" command="${lib.getExe self'.packages.kitty}"/></item>
                            <item label="Reconfigure"><action name="Reconfigure"/></item>
                            <item label="Exit"><action name="Exit"/></item>
                        </menu>
                    </openbox_menu>
                '';
            };
        };
    };
}
