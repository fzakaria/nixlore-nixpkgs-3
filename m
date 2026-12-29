From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] gnome: 51.1 -> 51.2
Date: Tue, 29 Dec 2026 21:12:51 +0000
Message-ID: <600515.c8200047257@nixpkgs.nixlore.dev>
In-Reply-To: <600515@nixpkgs.nixlore.dev>
References: <600515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600515#issuecomment-8200047257
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All failures are existing failures.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 600515`
Commit: `1b7e8c23ceb6a6541b61d7abc01f10e739167763`

---
### `x86_64-linux`

  ⏩ 5 packages marked as broken and skipped:

- gnunet-gtk
- haskellPackages.termonad
- haskellPackages.vtegtk3
- termonad
- xmonad-log-applet

  ⏩ 1 package present in ofBorg's evaluation, but not found in the checkout:

- tests.pkg-config.defaultPkgConfigPackages.vte-2.91

  ⏩ 1 package blacklisted:

- tests.pkg-config.defaultPkgConfigPackages.tests-combined

  ❌ 11 packages failed to build:

- ashpd-demo
- gnunet-messenger-cli
- gnunet
- fotema
- libgnunetchat
- taler-exchange
- taler-twister
- taler-merchant
- taler-challenger
- taler-sync
- taler-mdb

  ✅ 483 packages built:

- OVMFFull
- annotator
- bamf
- apx-gui
- blackbox-terminal
- arc-theme
- abiword
- ayatana-indicator-display
- appvm
- bazaar
- budgie-desktop
- budgie-systemmonitor-applet
- budgie-user-indicator-redux
- almanah
- breeze-hacked-cursor-theme
- buzztrax
- bulky
- arx-libertatis
- capitaine-cursors
- budgie-gsettings-overrides
- cherrytree
- catppuccin-cursors
- calls
- asciidoc-full
- cheese
- bubblemail
- budgie-analogue-clock-applet
- adapta-gtk-theme
- code-nautilus
- colima
- asciidoc-full-with-plugins
- budgie-desktop-with-plugins
- commit
- constrict
- cinnamon-screensaver
- convey
- buffer
- cot (python314Packages.cot)
- crackxls
- budgie-control-center
- d-spy
- das_watchdog
- cinnamon
- cosmic-greeter
- cinnamon-session
- dialect
- debos
- dissent
- distroshelf
- clevis
- doodle
- earlybird
- diagrams-as-code
- collabora-desktop
- collabora-online
- epiphany
- electricsheep
- evolution-data-server
- evolution-data-server-gtk4
- eiciel
- ayatana-indicator-datetime
- endeavour
- collision
- file-roller
- fim
- dropbox-cli
- folks
- cinnamon-gsettings-overrides
- find-billy
- evolution
- evolution-ews
- gamt
- flare-signal
- garcon
- geany-with-vte
- geary
- fzf-preview
- evolutionWithPlugins
- glycin-loaders
- glycin-thumbnailer
- gelly
- dblatexFull
- gnome-applets
- germinal
- gnome-calendar
- gnome-commander
- gnome-console
- clockenstein
- gnome-contacts
- gnome-extension-manager
- gnome-builder
- gnome-manuals
- geeqie
- fractal
- gnome-notes
- gnome-maps
- gnome-panel-with-modules
- gnome-panel
- gnome-robots
- gnome-flashback
- gnome-remote-desktop
- gnome-shell-extensions
- gnome-shell
- gnome-system-monitor
- gnome-terminal
- field-monitor
- gnome-text-editor
- gnome-usage
- gnome-software
- gajim
- gnome-user-docs
- gnomeExtensions.ddterm
- gnomeExtensions.easyScreenCast
- gnome-session
- gnomeExtensions.gsconnect
- gnome.nixos-gsettings-overrides
- gnomeExtensions.system-monitor-next
- gnomeExtensions.system-monitor
- gnomeExtensions.user-themes-x
- gnomeExtensions.vitals
- gnumeric
- goffice
- goldboot
- gpaste
- gnome-boxes
- grisbi
- gruvbox-gtk-theme
- gnome-browser-connector
- grilo-plugins
- gtkdialog
- gst-thumbnailers
- gtkterm
- gtranslator
- gnomeExtensions.desktop-icons-ng-ding
- gtkd
- hackneyed
- guestfs-tools
- gnome-music
- gnome-tweaks
- gnome-control-center
- highscore-unwrapped
- gnomeExtensions.gtk4-desktop-icons-ng-ding
- iagno
- identity
- inkscape
- haskellPackages.gi-vte
- highscore
- inkscape-with-extensions
- insync-nautilus
- ivyterm
- iso-flags-png-320x240
- iso-flags
- kata-runtime
- k40-whisperer
- kermit-terminal
- rep (kakounePlugins.rep)
- konbucase
- jogger
- libcdr
- libdex
- libfoundry
- libglycin
- libglycin-gtk4
- libextractor
- libgsf
- libgtop
- hikounomizu
- libmwaw
- libpst
- disorderfs
- kube-diagrams
- kdePackages.calligra
- libguestfs (python314Packages.guestfs)
- inkscape-extensions.textext
- guake
- libguestfs-with-appliance
- hypnotix
- komikku
- libshumate
- libspelling
- libvisio
- libvisio2svg
- libwpd
- libwpd_08
- libwpg
- libxfce4ui
- lifeograph
- lima
- gotenberg
- lima-full
- localsearch
- loupe
- libreoffice-collabora
- luksmeta
- lxterminal
- lyra-cursors
- libreoffice-qt (libreoffice-qt-stable)
- marco
- mate-applets
- mate-control-center
- libreoffice-unwrapped (libreoffice-stable-unwrapped)
- mate-gsettings-overrides
- mate-media
- marble-shell-theme
- mate-notification-daemon
- mate-panel
- mate-netbook
- libreoffice (libreoffice-stable)
- mate-indicator-applet
- mate-power-manager
- mate-screensaver
- mate-sensors-applet
- mate-session-manager
- mate-system-monitor
- mate-settings-daemon-wrapped
- mate-terminal
- mate-wayland-session
- mate-utils
- metacity
- material-cursors
- minder
- mate-panel-with-applets
- mate-tweak
- mousepad
- mkosi-full
- mutter
- msitools
- mutter48 (pantheon.mutter)
- mlterm-wayland
- nautilus-open-in-blackbox
- nautilus-python
- nemo
- nautilus-open-any-terminal
- nemo-fileroller
- nemo-python
- nemo-seahorse
- nautilus
- nemo-preview
- nemo-with-extensions
- neovim-gtk
- newsflash
- mlterm
- nocturne
- open-watcom-bin-unwrapped
- open-watcom-bin
- openrgb-plugin-hardwaresync
- orage
- orbiton
- numix-cursor-theme
- openrgb-with-all-plugins
- orca
- nemu
- pantheon.appcenter
- pantheon.elementary-bluetooth-daemon
- pantheon.elementary-calendar
- pantheon.elementary-calculator
- pantheon.elementary-capnet-assist
- pantheon.elementary-camera
- pantheon.elementary-dock
- pantheon.elementary-feedback
- libreoffice-qt-unwrapped (libreoffice-qt-stable-unwrapped)
- pantheon.elementary-code
- pantheon.elementary-iconbrowser
- pantheon.elementary-mail
- pantheon.elementary-maps
- out-of-tree
- pantheon-tweaks
- pantheon.elementary-notifications
- pantheon.elementary-gsettings-schemas
- pantheon.elementary-music
- pantheon.elementary-screenshot
- pantheon.elementary-shortcut-overlay
- pantheon.elementary-tasks
- pantheon.elementary-terminal
- pantheon.epiphany
- pantheon.file-roller-contract
- pantheon.gala
- pantheon.granite7
- pantheon.elementary-videos
- pantheon.pantheon-agent-polkit
- pantheon.sideload
- pantheon.switchboard
- pantheon.switchboard-plug-applications
- pantheon.switchboard-plug-bluetooth
- pantheon.elementary-monitor
- pantheon.switchboard-plug-datetime
- pantheon.switchboard-plug-display
- pantheon.switchboard-plug-about
- pantheon.switchboard-plug-mouse-touchpad
- pantheon.elementary-session-settings
- pantheon.switchboard-plug-onlineaccounts
- pantheon.switchboard-plug-notifications
- pantheon.switchboard-plug-parental-controls
- pantheon.switchboard-plug-network
- pantheon.switchboard-plug-printers
- pantheon.switchboard-plug-sharing
- pantheon.elementary-onboarding
- pantheon.switchboard-plug-keyboard
- pantheon.switchboard-plug-sound
- pantheon.switchboard-plug-pantheon-shell
- pantheon.wingpanel
- pantheon.switchboard-plug-wacom
- pantheon.wingpanel-indicator-bluetooth
- pantheon.wingpanel-indicator-a11y
- pantheon.wingpanel-indicator-keyboard
- pantheon.switchboard-plug-power
- pantheon.wingpanel-indicator-network
- pantheon.wingpanel-indicator-nightlight
- pantheon.wingpanel-indicator-datetime
- pantheon.wingpanel-indicator-power
- pantheon.wingpanel-indicator-sound
- pantheon.wingpanel-indicator-notifications
- pantheon.wingpanel-quick-settings
- pantheon.xdg-desktop-portal-pantheon
- pantheon.switchboard-plug-security-privacy
- parole
- pantheon.elementary-greeter
- papers
- pantheon.switchboard-with-plugs
- pantheon.wingpanel-applications-menu
- phoc
- pix
- planify
- pantheon.wingpanel-with-indicators
- pods
- plank
- ptyxis
- python314Packages.diagrams
- pdftowrite
- phosh-mobile-settings
- python314Packages.python-xapp
- diffoscope
- phosh
- phrog
- python314Packages.osc-diagram
- recoll (python314Packages.recoll)
- lomiri.lomiri-docviewer-app
- qemu
- python315Packages.python-xapp
- python315Packages.osc-diagram
- python315Packages.diagrams
- qemu_kvm
- qtemu
- python315Packages.guestfs
- quickemu
- ltspice
- python314Packages.paperwork-backend
- python315Packages.cot
- reflection
- paperwork
- regreet
- ristretto
- remmina
- roxterm
- recordbox
- python315Packages.recoll
- sakura
- rufin
- shortwave
- seabird
- scribus
- showtime
- stamp
- sticky
- stupidterm
- snapshot
- sla2pdf
- superlight
- swaysettings
- qemu_full
- sysprof
- swaynotificationcenter
- sushi
- python314Packages.paperwork-shell
- taxi
- tang
- terminator
- rofi-top
- thunar-archive-plugin
- thunar-media-tags-plugin
- thunar (thunar-unwrapped)
- thunar-vcs-plugin
- thunar-volman
- thunar-shares-plugin
- tilda
- recoll-kio
- timeshift-minimal
- thunar-dropbox-plugin
- recoll-krunner
- tilix
- totem
- tumbler
- timeshift-unwrapped
- turntable
- tym
- typesetter
- tsukimi
- unoconv
- unfold
- valent
- twemoji-color-font-src
- velocitty
- vdrPlugins.xineliboutput
- vimix-cursors
- timeshift
- tuba
- tokyonight-gtk-theme
- volantes-cursors
- virt-manager
- vte
- vte-gtk4
- vmctl
- warpinator
- vala-language-server
- convertx
- wv
- wpa_supplicant_gui
- xapp
- wv2
- waydroid-helper
- xdg-desktop-portal-xapp
- recoll-nox
- xed-editor
- vscode-extensions.prince781.vala
- xfce4-alsa-plugin
- xfce4-appfinder
- xfce4-battery-plugin
- xapp-thumbnailers
- xemu
- xfburn
- xfce4-clipman-plugin
- xfce4-cpufreq-plugin
- xfce4-docklike-plugin
- xfce4-exo
- xfce4-eyes-plugin
- xfce4-dict
- xfce4-fsguard-plugin
- xfce4-dockbarx-plugin
- xfce4-genmon-plugin
- xfce4-mailwatch-plugin
- xfce4-i3-workspaces-plugin
- xfce4-mpc-plugin
- xfce4-cpugraph-plugin
- xfce4-netload-plugin
- xfce4-notes-plugin
- xfce4-panel
- xfce4-notifyd
- xfce4-power-manager
- xfce4-panel-profiles
- xfce4-pulseaudio-plugin
- xfce4-screenshooter
- xepub
- xfce4-session
- xfce4-settings
- xfce4-screensaver
- xfce4-taskmanager
- xfce4-time-out-plugin
- xfce4-sensors-plugin
- xfce4-verve-plugin
- xfce4-timer-plugin
- xfce4-weather-plugin
- xfce4-terminal
- xfce4-whiskermenu-plugin
- xfce4-windowck-plugin
- xfdesktop
- xfce4-xkb-plugin
- xfwm4
- xfmpc
- xfdashboard
- xmonad-log-applet-mate
- xreader
- xviewer
- xfce4-systemload-plugin
- virt-viewer
- vagrant
- wingpanel-indicator-namarupa
- zepp-simulator
- youtrack
- themechanger
- quickgui
- newelle
- alpaca
- virt-v2v

---

ashpd-demo
<pre>   = note: available field is: `_address`

error[E0609]: no field `size` on type `spa_pod_builder`
  --&gt; /build/cargo-deps-vendor/source-registry-0/libspa-0.8.0/src/pod/builder.rs:39:25
   |
39 |         (*this).builder.size = (*this)
   |                         ^^^^ unknown field
   |
   = note: available field is: `_address`

   Compiling cairo-rs v0.20.7
   Compiling gstreamer v0.23.5
   Compiling graphene-rs v0.20.9
For more information about this error, try `rustc --explain E0609`.
error: could not compile `libspa` (lib) due to 2 previous errors
warning: build failed, waiting for other jobs to finish...
[3/4] Merging translations for data/com.belmoussaoui.ashpd.demo.desktop
FAILED: [code=101] src/ashpd-demo
/nix/store/q6644a4ymkpgp11byxyl1l43l2rljz8b-coreutils-9.12/bin/env CARGO_HOME=/build/source/ashpd-demo/build/cargo-home /nix/store/iqlnslasiklamy4r7i1wxm187b4z4lms-cargo-1.100.1/bin/cargo bo
ninja: build stopped: subcommand failed.</pre>

fotema
<pre>  cargo:rerun-if-changed=hwcontext_wrapper.h
  cargo:rerun-if-changed=hwcontext_stubs/vulkan/vulkan.h
  cargo:rerun-if-changed=hwcontext_stubs/VideoToolbox/VideoToolbox.h
  cargo:rerun-if-changed=hwcontext_stubs/va/va.h
  cargo:rerun-if-changed=hwcontext_stubs/mfxvideo.h
  cargo:rerun-if-changed=hwcontext_stubs/mfx/mfxvideo.h

  --- stderr
  /nix/store/q7py8ss8p1ihx0vvjzhgnqgq9v2dbjqk-ffmpeg-9.1-dev/include/libavutil/hwcontext_cuda.h:66:5: error: unknown type name &#x27;CUarray&#x27;
  /nix/store/q7py8ss8p1ihx0vvjzhgnqgq9v2dbjqk-ffmpeg-9.1-dev/include/libavutil/hwcontext_cuda.h:89:5: error: unknown type name &#x27;CUDA_ARRAY3D_DESCRIPTOR&#x27;
  /nix/store/q7py8ss8p1ihx0vvjzhgnqgq9v2dbjqk-ffmpeg-9.1-dev/include/libavutil/hwcontext_cuda.h:105:5: error: unknown type name &#x27;CUarray&#x27;

  thread &#x27;main&#x27; (5384) panicked at /build/fotema-2.5.2-vendor/source-registry-0/ffmpeg-sys-next-9.0.1/build.rs:1873:10:
  Unable to generate bindings: ClangDiagnostic(&quot;/nix/store/q7py8ss8p1ihx0vvjzhgnqgq9v2dbjqk-ffmpeg-9.1-dev/include/libavutil/hwcontext_cuda.h:66:5: error: unknown type name &#x27;CUarr)
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...
[3/4] Merging translations for data/app.fotema.Fotema.metainfo.xml
FAILED: [code=101] src/fotema
/nix/store/q6644a4ymkpgp11byxyl1l43l2rljz8b-coreutils-9.12/bin/env CARGO_HOME=/build/source/build/cargo-home /nix/store/iqlnslasiklamy4r7i1wxm187b4z4lms-cargo-1.100.1/bin/cargo build --mania
ninja: build stopped: subcommand failed.</pre>
