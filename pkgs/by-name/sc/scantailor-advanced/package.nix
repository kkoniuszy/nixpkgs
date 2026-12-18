{
  lib,
  stdenv,
  fetchFromGitHub,
  cmake,
  libsForQt5,
  libjpeg,
  libpng,
  libtiff,
  boost,
}:

stdenv.mkDerivation (finalAttrs: {
  pname = "scantailor-advanced";
  version = "1.2.1";

  src = fetchFromGitHub {
    owner = "ScanTailor-Advanced";
    repo = "scantailor-advanced";
    rev = "v${finalAttrs.version}";
    sha256 = "sha256-7TCEbTf1OJuU/MidEwAwwXxIctKDlwBDXLKLTXCi+OQ=";
  };

  nativeBuildInputs = [
    cmake
    libsForQt5.wrapQtAppsHook
    libsForQt5.qttools
  ];
  buildInputs = [
    libjpeg
    libpng
    libtiff
    boost
    libsForQt5.qtbase
  ];

  meta = {
    homepage = "https://github.com/vigri/scantailor-advanced";
    description = "Interactive post-processing tool for scanned pages (vigri's fork)";
    mainProgram = "scantailor";
    license = lib.licenses.gpl3Plus;
    maintainers = [ ];
    platforms = with lib.platforms; gnu ++ linux ++ darwin;
  };
})
