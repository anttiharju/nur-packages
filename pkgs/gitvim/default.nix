{
  lib,
  rustPlatform,
  fetchFromGitHub,
}:

rustPlatform.buildRustPackage rec {
  pname = "gitvim";
  version = "0.2.3";
  revision = "3d006b9dc5b8b97dff4b38adaf90df872514ad46";

  src = fetchFromGitHub {
    owner = "anttiharju";
    repo = "gitvim";
    rev = revision;
    hash = "sha256-PyTolbxcTPmmEFtjeiaw6405vVNobaQP8Nx9tYB1KAc=";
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

  postInstall = ''
    ln -s "gitvim" "$out/bin/vim"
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
