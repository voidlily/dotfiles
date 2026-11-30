{
  stdenvNoCC,
  lib,
}:
stdenvNoCC.mkDerivation {
  pname = "ttf-hymmnos-ar-ciela";
  version = "1.0";
  src = ./fonts;

  installPhase = ''
    mkdir -p $out/share/fonts/truetype/
    cp -r $src/*.{ttf,otf} $out/share/fonts/truetype/
  '';

  meta = with lib; {
    description = "Hymmnos and Ar ciela fonts from Ar tonelico";
    homepage = "https://hymmnoserver.uguu.ca/";
    platforms = platforms.all;
  };
}
