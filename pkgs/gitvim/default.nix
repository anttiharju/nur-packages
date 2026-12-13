{
  lib,
  rustPlatform,
  fetchFromGitHub,
}:

rustPlatform.buildRustPackage rec {
  pname = "gitvim";
  version = "0.1.2";
  revision = "9e1a20172216056dbabb25adb61c9e2bdbf1b96f";

  src = fetchFromGitHub {
    owner = "anttiharju";
    repo = "gitvim";
    rev = revision;
    hash = "sha256-8+mVgMQky7smdJLd0+L3FBRAlOPfjUkfLAaQoTGJUmQ=";
  };

  cargoLock = {
    lockFile = ./Cargo.lock;
  };

  cargoBuildFlags = [ "--all-features" ];

  postPatch = ''
    substituteInPlace Cargo.toml --replace-fail \
      $'[package]\n' \
      $'[package]\nversion = "${version}"\n'
    substituteInPlace Cargo.lock "$cargoDepsCopy/Cargo.lock" --replace-fail \
      $'name = "gitvim"\nversion = "0.0.0"' \
      $'name = "gitvim"\nversion = "${version}"'
  '';

  meta = {
    homepage = "anttiharju.dev/gitvim";
    description = "A Vim-style Git editor in Rust for when Vim takes longer to start than it takes to write the commit message.";
    changelog = "https://github.com/anttiharju/gitvim/releases/tag/v${version}";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ anttiharju ];
    mainProgram = "gitvim";
  };
}
