{ config, pkgs, ... }:

{
  home.username = "qsv0724";
  home.homeDirectory = "/home/qsv0724";
  home.stateVersion = "26.05";

  gtk = {
    enable = true;
    theme = {
      name = "catppuccin-mocha-mauve-standard";
      package = pkgs.catppuccin-gtk.override {
        accents = [ "mauve" ];
        size = "standard";
        variant = "mocha";
      };
    };

    gtk3.extraConfig = {
      gtk-application-prefer-dark-theme = 1;
    };

    gtk4 = {
      theme = config.gtk.theme;
      extraConfig = {
        gtk-application-prefer-dark-theme = 1;
      };
    };

    iconTheme = {
      name = "Papirus-Dark";
      package = pkgs.papirus-icon-theme;
    };

    cursorTheme = {
      name = "Bibata-Modern-Classic";
      package = pkgs.bibata-cursors;
      size = 24;
    };
  };

  programs.bash = {
    enable = true;
    shellAliases = {
        nrs = "cd ~/nixos-config && git add . && sudo nixos-rebuild switch && git commit -m \"update: $(date '+%Y-%m-%d %H:%M')\" && git push";
    };
  };

  programs.kitty = {
    enable = true;
    themeFile = "Catppuccin-Mocha";
    font = {
      name = "JetBrainsMono Nerd Font";
      size = 11;
    };
    settings = {
      background_opacity = "0.92";
      window_padding_width = 8;
      confirm_os_window_close = 0;
    };
  };

  dconf.settings = {
    "org/gnome/desktop/interface" = {
      color-scheme = "prefer-dark";
      gtk-theme = "catppuccin-mocha-mauve-standard";
    };
  };

  # XFCE settings
  xfconf = {
      enable = true;
      settings = {
        xsettings = {
          "Net/ThemeName" = "catppuccin-mocha-mauve-standard";
          "Net/IconThemeName" = "Papirus-Dark";
          "Gtk/CursorThemeName" = "Bibata-Modern-Classic";
          "Gtk/DecorationLayout" = "menu:minimize,maximize,close";
        };
    
        xfwm4 = {
          "general/theme" = "Default";
          "general/box-move" = true;
          "general/box-resize" = true;
          "general/raise-on-click" = true;
          "general/tile_on_edge" = true;
        };
    
        "xfce4-desktop" = {
          "backdrop/screen0/monitor0/workspace0/image-path" = "/home/qsv0724/Imagens/Walls/minimal_landscape.jpg";
          "desktop-icons/show-thumbnails" = true;
        };
    
        thunar = {
          "last-view" = "ThunarIconView";
          "last-icon-view-zoom-level" = "THUNAR_ZOOM_LEVEL_100_PERCENT";
          "misc-single-click" = false;
          "misc-confirm-rename" = false;
          "misc-parallel-transfers" = true;
        };
    
        "xfce4-power-manager" = {
          "xfce4-power-manager/blank-on-ac" = 0;
          "xfce4-power-manager/dpms-enabled" = false;
        };
    
       # Atalhos: override evita que o XFCE reintroduza padrões conflitantes
       "xfce4-keyboard-shortcuts" = {
          "commands/custom/override" = true;
          "xfwm4/custom/override" = true;
        
          # Desativar explicitamente os atalhos padrão que podem estar ocupando suas teclas
          "commands/default/<Super>m" = null;
          "commands/default/<Super>w" = null;
          "xfwm4/default/<Super>m" = null;
          "xfwm4/default/<Super>w" = null;
        
          # Seus atalhos personalizados
          "commands/custom/<Super>m" = "kitty";
          "commands/custom/<Super>w" = "librewolf";
          "commands/custom/<Super>e" = "thunar";
          "commands/custom/Super_L" = "xfce4-popup-appfinder";
          "commands/custom/<Shift><Super>l" = "xfce4-session-logout";
        };
    
        # Painel: formato correto para o Home Manager
        "xfce4-panel" = {
          "configver" = 2;
          "panels/dark-mode" = true;
          "panels/panel-1/plugin-ids" = [ 1 2 3 4 5 ];
          "panels/panel-1/position" = "p=6;x=0;y=0";
          "panels/panel-1/position-locked" = true;
          "panels/panel-1/size" = 24;
    
          "plugins/plugin-1" = "applicationsmenu";
          "plugins/plugin-2" = "tasklist";
          "plugins/plugin-3" = "separator";
          "plugins/plugin-4" = "pager";
          "plugins/plugin-5" = "clock";
        };
      };
    };  
  # librewolf settings
  programs.librewolf = {
      enable = true;
  
      policies = {
        DontCheckDefaultBrowser = true;
        DisablePocket = true;
        DisableTelemetry = true;
        OfferToSaveLogins = false;
        DefaultDownloadDirectory = "${config.home.homeDirectory}/Downloads";
  
        # Oculta a barra de favoritos fixa (mantendo o acesso pelo atalho Ctrl + B)
        DisplayBookmarksToolbar = "never";
  
        ExtensionSettings = let
          moz = short: "https://addons.mozilla.org/firefox/downloads/latest/${short}/latest.xpi";
        in {
          "{8446b178-c865-4f5c-8ccc-1d7887811ae3}" = {
            install_url = moz "catppuccin-mocha-mauve-git";
            installation_mode = "force_installed";
            updates_disabled = true;
          };
        };
      };
  
      settings = {
        # Tema escuro Catppuccin
        "privacy.resistFingerprinting" = false;
        "ui.systemUsesDarkTheme" = 1;
        "layout.css.prefers-color-scheme.content-override" = 0;
        "extensions.activeThemeID" = "{8446b178-c865-4f5c-8ccc-1d7887811ae3}";
  
        # Ativa abas verticais nativas
        "sidebar.revamp" = true;
        "sidebar.verticalTabs" = true;
  
        # Mantém cookies e logins salvos ao fechar, apagando apenas histórico, pesquisas e downloads
        "privacy.sanitize.sanitizeOnShutdown" = true;
        "privacy.clearOnShutdown.cookies" = false;
        "privacy.clearOnShutdown.sessions" = false;
        "privacy.clearOnShutdown.offlineApps" = false;
        "privacy.clearOnShutdown.cache" = true;
        "privacy.clearOnShutdown.history" = true;
        "privacy.clearOnShutdown.downloads" = true;
        "privacy.clearOnShutdown.formdata" = true;
        "privacy.clearOnShutdown_v2.cookiesAndStorage" = false;
        "privacy.clearOnShutdown_v2.cache" = true;
        "privacy.clearOnShutdown_v2.historyFormDataAndDownloads" = true;
      };
  
      profiles.default = {
        id = 0;
        isDefault = true;
  
        # Favoritos declarativos (acessíveis no menu lateral via Ctrl + B)
        bookmarks = {
          force = true;
          settings = [
            {
              name = "Gemini";
              url = "https://gemini.google.com";
            }
            {
              name = "Gmail";
              url = "https://mail.google.com/mail/u/0/?hl=pt-BR#inbox";
            }
            {
              name = "GitHub";
              url = "https://github.com/";
            }
            {
              name = "DeepSeek";
              url = "https://chat.deepseek.com";
            }
            {
              name = "Spotify";
              url = "https://open.spotify.com";
            }
            {
              name = "WhatsApp";
              url = "https://web.whatsapp.com";
            }
            {
              name = "YouTube";
              url = "https://www.youtube.com";
            }
          ];
        };
  
        search = {
          force = true;
          default = "ddg";
          privateDefault = "ddg";
  
          engines = {
            "Nix Packages" = {
              urls = [{
                template = "https://search.nixos.org/packages";
                params = [
                  { name = "channel"; value = "unstable"; }
                  { name = "query"; value = "{searchTerms}"; }
                ];
              }];
              icon = "${pkgs.nixos-icons}/share/icons/hicolor/scalable/apps/nix-snowflake.svg";
              definedAliases = [ "@np" ];
            };
  
            "Nix Options" = {
              urls = [{
                template = "https://search.nixos.org/options";
                params = [
                  { name = "channel"; value = "unstable"; }
                  { name = "query"; value = "{searchTerms}"; }
                ];
              }];
              icon = "${pkgs.nixos-icons}/share/icons/hicolor/scalable/apps/nix-snowflake.svg";
              definedAliases = [ "@no" ];
            };
  
            "NixOS Wiki" = {
              urls = [{
                template = "https://wiki.nixos.org/w/index.php";
                params = [{ name = "search"; value = "{searchTerms}"; }];
              }];
              icon = "${pkgs.nixos-icons}/share/icons/hicolor/scalable/apps/nix-snowflake.svg";
              definedAliases = [ "@nw" ];
            };
          };
        };
      };
    };

  programs.home-manager.enable = true;
}
