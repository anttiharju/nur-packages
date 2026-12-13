{
  lib,
  rustPlatform,
  fetchFromGitHub,
}:

rustPlatform.buildRustPackage rec {
  pname = "gitvim";
  version = "0.1.0";
  revision = "4fe7c1b66b5f9d0639d893080ea55d9753b82d09";

  src = fetchFromGitHub {
    owner = "anttiharju";
    repo = "gitvim";
    rev = revision;
    hash = "sha256-tQCAZPXOxkuQnIkdx7IqZ+JZvlLENwP7yG9nyVv74ag=";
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
