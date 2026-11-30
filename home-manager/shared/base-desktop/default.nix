{
  pkgs,
  config,
  lib,
  ...
}:

let
  browserRouter = pkgs.writeShellScriptBin "browser-router" ''
    case "$1" in
      *://meet.google.com/*) exec ${config.programs.chromium.finalPackage}/bin/vivaldi "$1" ;;
      *) exec ${lib.getExe config.programs.firefox.finalPackage} "$1" ;;
    esac
  '';
in
{
  imports = [
    ../hyprland
  ];

  programs.firefox = {
    enable = true;
    configPath = "${config.xdg.configHome}/mozilla/firefox";
    policies = {
      Certificates.ImportEnterpriseRoots = true;
      DisablePrivateBrowsing = true;
    };
  };

  programs.chromium = {
    enable = true;
    package = pkgs.vivaldi;
    commandLineArgs = [
      "--disable-features=WaylandWpColorManagerV1"
      "--force-device-scale-factor=1"
    ];
  };

  home.packages = [ browserRouter ];

  xdg.desktopEntries.browser-router = {
    name = "Browser Router";
    exec = "${browserRouter}/bin/browser-router %u";
    mimeType = [
      "x-scheme-handler/http"
      "x-scheme-handler/https"
    ];
    noDisplay = true;
  };

  xdg.mimeApps = {
    enable = true;
    defaultApplications = {
      "x-scheme-handler/http" = "browser-router.desktop";
      "x-scheme-handler/https" = "browser-router.desktop";
      "x-scheme-handler/slack" = "slack.desktop";
      "x-scheme-handler/postman" = "Postman.desktop";
      "x-scheme-handler/bruno" = "bruno.desktop";
      "x-scheme-handler/jetbrains" = "jetbrainsd.desktop";
      "x-scheme-handler/claude-cli" = "claude-code-url-handler.desktop";
      "application/pdf" = "okularApplication_pdf.desktop";
      "application/zip" = "xarchiver.desktop";
    };
  };

  # Apps rewrite these files themselves; HM owns them now.
  xdg.configFile."mimeapps.list".force = true;
  xdg.dataFile."applications/mimeapps.list".force = true;
}
