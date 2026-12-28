{
  description = "snap: program runner for Bend 2";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  # bendlang/bend's flake at the commit that packages 2.0.41 (the v2.0.41 tag
  # may still package 2.0.40)
  inputs.bend = {
    url = "github:bendlang/bend/24cb8940881f80e3123d868f57f18c60592c7a8b";
    inputs.nixpkgs.follows = "nixpkgs";
  };
  inputs.ez = {
    url = "github:Emerging-Patterns/ez";
    inputs.nixpkgs.follows = "nixpkgs";
    inputs.bend.follows = "bend";
  };

  outputs = { self, nixpkgs, ... }@inputs:
    let
      systems = [ "x86_64-linux" "aarch64-linux" "aarch64-darwin" ];
      forEach = nixpkgs.lib.genAttrs systems;
      outputsFor = system:
        let
          pkgs = nixpkgs.legacyPackages.${system};
          ez = inputs.ez.lib.${system};
          ezBin = inputs.ez.packages.${system}.default;
          bend = inputs.bend.packages.${system}.default;
          bolt = ez.toolPackage { name = "bolt"; src = self; inherit bend; wrapFlags = ez.rtsFlags bend [ "--gpu" "off" ]; };
          bend-cc = ez.bend-cc;
          demo = ez.mkPackage {
            inherit bend;
            src = self;
            pname = "demo";
            version = "1.7.0"; # x-release-please-version
            entry = "examples/demo/main.bend";
          };
        in {
          packages = { inherit bend demo bend-cc; ez = ezBin; inherit bolt; default = demo; };
          apps.default = { type = "app"; program = "${demo}/bin/demo"; };
          checks = {
            inherit demo;
            # A program may hold two versions of this package, when one of its
            # dependencies imports another version than it does. Both copies
            # of the foreign C are then in one file, and have to compile there.
            two-copies = pkgs.runCommand "snap-two-copies" {
              nativeBuildInputs = [ bend pkgs.llvmPackages_19.clang ];
              BEND_LIB = ez.bendLib ./ez.lock.toml;
              BEND_NO_TELEMETRY = "1";
            } ''
              export HOME=$TMPDIR
              for copy in one two; do mkdir $copy; cp -r ${self}/src $copy/src; done
              cat > main.bend <<'EOF'
              import Base
              import ./one/src/effect.bend as One
              import ./two/src/effect.bend as Two

              def main() -> IO(Unit):
                do IO<Unit>:
                  a : String <- One.snaprun.exec("")
                  b : String <- One.snaprun.start("")
                  c : String <- One.snaprun.par("")
                  d : String <- Two.snaprun.exec("")
                  e : String <- Two.snaprun.start("")
                  f : String <- Two.snaprun.par("")
                  IO.print(String.join([a, b, c, d, e, f], " "))
              EOF
              bend main.bend -o main.c
              test "$(grep -c '^  io_eff(CID_\(one\|two\)_' main.c)" = 6
              clang -std=c11 -fsyntax-only -Wno-unused-command-line-argument main.c
              touch $out
            '';
            proofs = ez.mkProofs { ez = ezBin; src = self; };
            lint = ez.mkLint { src = self; };
          };
          devShells.default = ez.mkShell {
            src = self;
            packages = [ bend bend-cc ezBin ];
          };
        };
      perSystem = forEach outputsFor;
      each = name: forEach (system: perSystem.${system}.${name});
    in {
      packages = each "packages";
      checks = each "checks";
      apps = each "apps";
      devShells = each "devShells";
    };
}
