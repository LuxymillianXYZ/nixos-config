# Edit this configuration file to define what should be installed on
# your system. Help is available in the configuration.nix(5) man page, on
# https://search.nixos.org/options and in the NixOS manual (`nixos-help`).

{ config, lib, pkgs, ... }:

let
  myOBS = pkgs.obs-studio.overrideAttrs (oldAttrs: rec {
    buildInputs = oldAttrs.buildInputs or [] ++ [ pkgs.ffmpeg-full ];
  });
in



{
  imports =
    [ # Include the results of the hardware scan.
      ./hardware-configuration.nix
    ];


  nix.settings.experimental-features = [ "nix-command" "flakes" ];

  
  # Use the systemd-boot EFI boot loader.
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  # Use latest kernel.
  boot.kernelPackages = pkgs.linuxPackages_latest;

  networking.hostName = "sunset"; # Define your hostname.
  # Pick only one of the below networking options.
  # networking.wireless.enable = true;  # Enables wireless support via wpa_supplicant.
  networking.networkmanager.enable = true;  # Easiest to use and most distros use this by default.

  # Set your time zone.
  time.timeZone = "Europe/Zagreb";

  # Configure network proxy if necessary
  # networking.proxy.default = "http://user:password@proxy:port/";
  # networking.proxy.noProxy = "127.0.0.1,localhost,internal.domain";

  # Select internationalisation properties.
  # i18n.defaultLocale = "en_US.UTF-8";
  # console = {
  #   font = "Lat2-Terminus16";
  #   keyMap = "us";
  #   useXkbConfig = true; # use xkb.options in tty.
  # };

  # Enable the X11 windowing system.
  # services.xserver.enable = true;
  services.xserver = {
    enable = true;
    videoDrivers = [ "nvidia" ];
    windowManager.i3.enable = true;
    displayManager.lightdm.enable = true;
    desktopManager.xfce.enable = true;
  };

  hardware.nvidia = {
    modesetting.enable = true;
    powerManagement.enable = true;
    nvidiaSettings = true;
    open = false;
  };

  nixpkgs.config.cudaSupport = true;
  
  # Configure keymap in X11
  # services.xserver.xkb.layout = "us";
  # services.xserver.xkb.options = "eurosign:e,caps:escape";

  # Enable CUPS to print documents.
  # services.printing.enable = true;

  # Enable sound.
  # services.pulseaudio.enable = true;
  # OR
  services.pipewire = {
    enable = true;
    pulse.enable = true;
  };

  # Enable touchpad support (enabled default in most desktopManager).
  # services.libinput.enable = true;

  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users.luxymillian = {
    isNormalUser = true;
    extraGroups = [ "wheel" ]; # Enable ‘sudo’ for the user.
    packages = with pkgs; [
      tree
    ];
  };

  
  boot.kernelModules = [ "i2c-dev" ];

  

  programs.firefox.enable = true;

 # List packages installed in system profile.
 # You can use https://search.nixos.org/ to find more packages (and options).
  nixpkgs.config.allowUnfree = true;
  
  services.dbus.enable = true;
  environment.systemPackages = with pkgs; [
    vim # Do not forget to add an editor to edit configuration.nix! The Nano editor is also installed by default.
    wget
    kitty
    vscode
    fastfetch
    discord
    steam
    lxsession
    rofi
    (polybar.override {
      i3Support = true;
    })
    nitrogen
    git
    xfce.xfce4-settings
    xfce.thunar
    pavucontrol
    picom
    nordic
    papirus-icon-theme
    flatpak
    libnotify
    prismlauncher
    pinta
    xdotool
    myOBS
    ffmpeg-full
    font-awesome
    kdePackages.kdenlive
    jdk24
    copyq
    cava
    htop
    cmatrix
    rivalcfg
    feh
    peazip
    python312Packages.pip
    python312Packages.python
    
  ];
 
  services.tailscale.enable = true;

  xdg.portal.enable = true;
  services.flatpak.enable = true;
  xdg.portal.extraPortals = [
    pkgs.xdg-desktop-portal-gtk
  # or pkgs.xdg-desktop-portal-kde if you use KDE Plasma
  ];

  virtualisation.virtualbox.host.enable = true;

  hardware.graphics = {
    enable = true;
    enable32Bit = true;
  };

  
  environment.variables = {
    XDG_DATA_DIRS = lib.mkForce ''
      /var/lib/flatpak/exports/share:/nix/store/ml6yp8dpgcxgggf9akyhr1w19ifdhq0q-xfce4-settings-4.20.1/share:/nix/store/x0x7k51kfxnd6v0cyxln73pqzq2lmcl8-gsettings-desktop-schemas-48.0/share/gsettings-schemas/gsettings-desktop-schemas-48.0:/nix/store/6x7s7vfydrik42pk4599sm1jcqxmi1qp-gtk+3-3.24.49/share/gsettings-schemas/gtk+3-3.24.49:/nix/store/xqv8g80ggw4swpmfd1wwxjg4m8i157ra-colord-1.4.6/share/gsettings-schemas/colord-1.4.6:/nix/store/81f2pmz7y9jz2xdh44wg4cycc6q8wlac-xfce4-session-4.20.2/share:/nix/store/x0x7k51kfxnd6v0cyxln73pqzq2lmcl8-gsettings-desktop-schemas-48.0/share/gsettings-schemas/gsettings-desktop-schemas-48.0:/nix/store/6x7s7vfydrik42pk4599sm1jcqxmi1qp-gtk+3-3.24.49/share/gsettings-schemas/gtk+3-3.24.49:/nix/store/fv015nsbqlsnbyxm1q7c441vcgx3q0dc-desktops/share:/home/luxymillian/.nix-profile/share:/nix/profile/share:/home/luxymillian/.local/state/nix/profile/share:/etc/profiles/per-user/luxymillian/share:/nix/var/nix/profiles/default/share:/run/current-system/sw/share
    '';
    
    PATH = lib.mkForce ''
      /run/wrappers/bin:/home/luxymillian/.nix-profile/bin:/nix/profile/bin:/home/luxymillian/.local/state/nix/profile/bin:/etc/profiles/per-user/luxymillian/bin:/nix/var/nix/profiles/default/bin:/run/current-system/sw/bin:/nix/store/ch2v48p4ip1dh12iw265sxnj40jh38xc-kitty-0.42.1/bin:/nix/store/w9393s0xnbdy4v0dqlb1i5iv305bdnz9-imagemagick-7.1.1-47/bin:/nix/store/c4ibx1x2y2xn21zij6nnpcmnrclp58wq-ncurses-6.5-dev/bin:/var/lib/flatpak/exports/bin:/home/luxymillian/.nix-profile/bin:/nix/profile/bin:/home/luxymillian/.local/state/nix/profile/bin:/etc/profiles/per-user/luxymillian/bin:/nix/var/nix/profiles/default/bin:/run/current-system/sw/bin:/nix/store/ch2v48p4ip1dh12iw265sxnj40jh38xc-kitty-0.42.1/bin:/nix/store/w9393s0xnbdy4v0dqlb1i5iv305bdnz9-imagemagick-7.1.1-47/bin:/nix/store/c4ibx1x2y2xn21zij6nnpcmnrclp58wq-ncurses-6.5-dev/bin
    '';
  };



  services.udev.extraRules = ''
    # RivalCFG SteelSeries rule
    SUBSYSTEM=="usb", ATTR{idVendor}=="1038", MODE="0666"
  '';



  # Some programs need SUID wrappers, can be configured further or are
  # started in user sessions.
  # programs.mtr.enable = true;
  # programs.gnupg.agent = {
  #   enable = true;
  #   enableSSHSupport = true;
  # };

  # List services that you want to enable:

  # Enable the OpenSSH daemon.
  # services.openssh.enable = true;

  # Open ports in the firewall.
  # networking.firewall.allowedTCPPorts = [ ... ];
  # networking.firewall.allowedUDPPorts = [ ... ];
  # Or disable the firewall altogether.
  # networking.firewall.enable = false;

  # Copy the NixOS configuration file and link it from the resulting system
  # (/run/current-system/configuration.nix). This is useful in case you
  # accidentally delete configuration.nix.
  # system.copySystemConfiguration = true;

  # This option defines the first version of NixOS you have installed on this particular machine,
  # and is used to maintain compatibility with application data (e.g. databases) created on older NixOS versions.
  #
  # Most users should NEVER change this value after the initial install, for any reason,
  # even if you've upgraded your system to a new NixOS release.
  #
  # This value does NOT affect the Nixpkgs version your packages and OS are pulled from,
  # so changing it will NOT upgrade your system - see https://nixos.org/manual/nixos/stable/#sec-upgrading for how
  # to actually do that.
  #
  # This value being lower than the current NixOS release does NOT mean your system is
  # out of date, out of support, or vulnerable.
  #
  # Do NOT change this value unless you have manually inspected all the changes it would make to your configuration,
  # and migrated your data accordingly.
  #
  # For more information, see `man configuration.nix` or https://nixos.org/manual/nixos/stable/options#opt-system.stateVersion .
  system.stateVersion = "25.05"; # Did you read the comment?

}

