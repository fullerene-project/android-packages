{ channels }:

let
  pkgs = channels.n25_11;

  archive = pkgs.fetchurl {
    url = "https://github.com/fullerene-project/android-packages/releases/download/test/breezy-weather.tar.gz";
    sha256 = "cc822ef3ce18c39572a288645ef75bd010762d6c6244515dc266c4344a761061";
  };

  breezyPackage = pkgs.stdenv.mkDerivation {
    pname = "breezy-weather";
    version = "6.2.1";

    src = archive;
    dontUnpack = true;
    dontBuild = true;

    installPhase = ''
      mkdir -p "$out"
      tar -xzf "$src" -C "$out"
      # Если внутри архива есть корневая папка и нужно извлечь её содержимое прямо в $out:
      # tar -xzf "$src" --strip-components=1 -C "$out"
    '';

    passthru = {
      androidApplicationId = "org.breezyweather";
      logoUrl = "https://raw.githubusercontent.com/breezy-weather/breezy-weather/main/fastlane/metadata/android/en-US/images/icon.png";
      baseVersionCode = 60201;
      appVersionString = "6.2.1";
      releaseChannel = 10;
      appReleaseDate = "2026-06-07T00:00:00Z";
      releaseNotes = ''
        Improvements and fixes

            Cap temperature animation duration to 1 to 2 seconds
            Ensure pollutant and pollen concentrations are always positive to avoid a rare case of crash when some sources provide negative concentrations
            Notification widget - Daily - Fix reversed feels like setting

        Security

            Enable Arm memory tagging (MTE) asynchronous mode

        Sources

            AEMET - Fix current visibility and night wind speed units
            China - Use a server which is less likely to return invalid data when language is set to Chinese
            KNMI - Fix duplicate “Today” when migrating from another source
            KNMI - Fix precipitation probability being 100 times too low
            Recosanté - Removed source will no longer be available for choice in the source selection screens'';
      nixPackageRevision = 1;

      appName = "Breezy Weather";
      appSummary = "A Material Design Weather Application";
      appDescription = "A feature-rich weather app with good visualizations and more than 50 sources.";
      appLicense = "LGPL-3.0-only";
    };
  };

in {
  package = breezyPackage;

  devShell = pkgs.mkShell { };
}