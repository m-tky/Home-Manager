{
  pkgs,
  inputs,
  ...
}:
let
  llama-cpu =
    (inputs.ik-llama-cpp.packages.${pkgs.stdenv.hostPlatform.system}.default.override {
      useVulkan = false;
      useCuda = false;
    }).overrideAttrs
      (old: {
        NIX_CFLAGS_COMPILE = (old.NIX_CFLAGS_COMPILE or [ ]) ++ [
          "-mtune=znver3"
          "-O3"
          "-fno-math-errno"
          "-fno-trapping-math"
        ];
        cmakeFlags = (old.cmakeFlags or [ ]) ++ [
          "-DGGML_AVX2=ON"
          "-DGGML_FMA=ON"
          "-DGGML_F16C=ON"
          "-DGGML_NATIVE=ON"
          "-DGGML_OPENMP=ON"
          "-DGGML_AVX512=OFF"
          "-DGGML_BLAS=OFF"
          "-DCMAKE_INTERPROCEDURAL_OPTIMIZATION=ON"
        ];
        # ★ overrideAttrsの属性としてではなくpreconfigureでexportする
        preConfigure = ''
          export NIX_ENFORCE_NO_NATIVE=0
        ''
        + (old.preConfigure or "");
      });
  customJan = pkgs.callPackage ../features/desktop/jan.nix { };
in
{
  home.packages = with pkgs; [
    freecad
    kicad
    ryubing
    arduino-ide
    appimage-run
    customJan
    llama-cpu
  ];
  services.ollama = {
    enable = true;
    environmentVariables = {
      OLLAMA_LLM_LIBRARY = "cpu";
      OLLAMA_HOST = "0.0.0.0:11434";
    };
  };
  imports = [
    ../profiles/desktop.nix
    ../features/wayland/niri/default.nix
    ../features/wayland/niri/monitor/m75q.nix
    ../features/desktop/cad.nix
    ../features/development/cloud.nix
  ];
}
