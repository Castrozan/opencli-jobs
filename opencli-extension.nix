{ pkgs }:
let
  source = pkgs.fetchurl {
    url = "https://codeload.github.com/jackwener/OpenCLI/tar.gz/b5f7624f6fe6b77e13ea64216cb700a00c59b48d";
    hash = "sha256-/LpL4W5imXk6FhsorKz940187u5QUrxY29mzgM6i2as=";
  };
in
pkgs.runCommand "opencli-extension-1.0.29" { } ''
  tar -xzf ${source}
  mkdir -p "$out"
  cd OpenCLI-*/extension
  cp -R manifest.json dist icons idle.html popup.html popup.js "$out/"
''
