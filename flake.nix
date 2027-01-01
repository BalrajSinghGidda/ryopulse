{
  description = "RyoPulse — Corner Table HQ dashboard (native GTK shell + data tools)";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  };

  outputs = { self, nixpkgs }:
    let
      systems = [ "x86_64-linux" "aarch64-linux" ];
      forAllSystems = nixpkgs.lib.genAttrs systems;
    in
    {
      # What is packaged here, honestly:
      #   packages.default — the native Python + GTK4/libadwaita shell in
      #     native/. It reads a read-only replica at
      #     ~/.local/share/ryopulse/pulse.json (synced by Clara) and appends
      #     check-ins beside it; no data is baked into the package.
      #   NOT packaged — the live dashboard, which is the GitHub Pages PWA
      #     (balrajsinghgidda.github.io/ryopulse), and the Go+Gio shell in
      #     go/, which is parked. The tools in tools/ are stdlib-only and
      #     operate on a repo checkout (the recorder hardcodes
      #     ~/workspace/ryopulse), so they live in the devShell below rather
      #     than pretending to be installed binaries. Only the data schema
      #     is installed, as reference.
      packages = forAllSystems (system:
        let
          pkgs = nixpkgs.legacyPackages.${system};
          python = pkgs.python3.withPackages (ps: [ ps.pygobject3 ]);
        in
        {
          default = pkgs.stdenv.mkDerivation {
            pname = "ryopulse";
            version = "0.1.0";

            src = ./.;

            nativeBuildInputs = [
              pkgs.wrapGAppsHook4
              pkgs.gobject-introspection
              pkgs.makeWrapper
            ];

            buildInputs = [
              pkgs.gtk4
              pkgs.libadwaita
              python
            ];

            dontBuild = true;

            installPhase = ''
              runHook preInstall

              mkdir -p $out/bin \
                $out/share/ryopulse \
                $out/share/applications \
                $out/share/icons/hicolor/scalable/apps

              cp -r native/ryopulse $out/share/ryopulse/
              find $out/share/ryopulse -name __pycache__ -type d -prune \
                -exec rm -rf {} +
              cp -r schema $out/share/ryopulse/

              install -Dm644 native/data/dev.ryoku.ryopulse.svg \
                $out/share/icons/hicolor/scalable/apps/dev.ryoku.ryopulse.svg

              sed "s|^Exec=.*|Exec=$out/bin/ryopulse|" \
                native/data/dev.ryoku.ryopulse.desktop \
                > $out/share/applications/dev.ryoku.ryopulse.desktop

              makeWrapper ${python}/bin/python3 $out/bin/ryopulse \
                --add-flags "-m ryopulse" \
                --prefix PYTHONPATH : $out/share/ryopulse

              runHook postInstall
            '';

            meta = with pkgs.lib; {
              description = "RyoPulse native shell — Corner Table HQ dashboard for the Ryoku desktop";
              homepage = "https://balrajsinghgidda.github.io/ryopulse/";
              license = licenses.mit;
              platforms = platforms.linux;
              mainProgram = "ryopulse";
            };
          };
        });

      apps = forAllSystems (system: {
        default = {
          type = "app";
          program = "${self.packages.${system}.default}/bin/ryopulse";
        };
      });

      # For working on the data core: tools/record_reading.py,
      # tools/validate.py, tools/render_summary.py (stdlib only), plus the
      # GTK stack for running the native shell from the checkout
      # (cd native && python3 -m ryopulse).
      devShells = forAllSystems (system:
        let
          pkgs = nixpkgs.legacyPackages.${system};
        in
        {
          default = pkgs.mkShell {
            packages = [
              (pkgs.python3.withPackages (ps: [ ps.pygobject3 ]))
              pkgs.gtk4
              pkgs.libadwaita
              pkgs.gobject-introspection
              pkgs.git
            ];
          };
        });
    };
}
