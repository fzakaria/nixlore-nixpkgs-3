From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsoup: 2.52.2 -> 2.54.1 & valaSupport
Date: Thu, 21 Jul 2016 09:40:15 +0000
Message-ID: <16897.c234205830@nixpkgs.nixlore.dev>
In-Reply-To: <16897@nixpkgs.nixlore.dev>
References: <16897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16897#issuecomment-234205830
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

travis can't keep up:

```
fetching path ‘/nix/store/y0m5zv3p12r221zralxnqhp86ij39gf2-firefox-47.0.1.source.tar.xz’...

*** Downloading ‘https://cache.nixos.org/nar/1rydpy533jr81sjp9nv55fvw5z4hpms404g7y3553ji29h2qqisn.nar.xz’ to ‘/nix/store/y0m5zv3p12r221zralxnqhp86ij39gf2-firefox-47.0.1.source.tar.xz’...

curl: (18) transfer closed with 12838527 bytes remaining to read

/nix/store/hs8lf8v9qqfs9m3jqmm97nqg7wg9dqjw-xz-5.2.1/bin/xz: (stdin): Unexpected end of input

error: unexpected end-of-file

download of ‘https://cache.nixos.org/nar/0s4k2rsm1fm9svvhd48wgzjaqy3kwpfg29rf5vywsqz98dwl2pz1.nar.xz’ failed: No such file or directory

could not download ‘/nix/store/dlgcniy6xh0siapfa8h8l69mgf0yrb1z-bullet3-2.83.7-src’ from any binary cache

fetching path ‘/nix/store/dlgcniy6xh0siapfa8h8l69mgf0yrb1z-bullet3-2.83.7-src’ failed with exit code 1

fetching path ‘/nix/store/r4h6ljxkjbmg89jrbi4kw7jkwvm7692n-firefox.desktop’...

killing process 5386

killing process 5461

killing process 5475

killing process 5470

error: some substitutes for the outputs of derivation ‘/nix/store/85rsybndmxy20kl7jqxff14fjlssy39d-bullet3-2.83.7-src.drv’ failed (usually happens due to networking issues); try ‘--fallback’ to build derivation from source 

The invocation of "nix-build -A virtmanager -A kde4.kdenetwork -A kde5.plasma-nm -A networkmanager_l2tp -A eclipses.eclipse-cpp-42 -A gnome3.libsoup -A telepathy_qt -A gnome.gnome_panel -A gnome3.gnome-contacts -A gnome3.california -A pidgin-skypeweb -A subtitleeditor -A gnome3.pomodoro -A gnome3_18.gpaste -A uhttpmock -A gnome3_18.networkmanager_l2tp -A vimb-unwrapped -A gnome3_18.gnome-weather -A brasero -A gnome3_18.gnome-documents -A eclipses.eclipse-platform-451 -A gnome3.mutter -A gnome3_18.grilo-plugins -A telepathy_gabble -A gnome3_18.totem-pl-parser -A gst_plugins_good -A kde5.networkmanager-qt -A python27Packages.redNotebook -A eclipses.eclipse-sdk-45 -A wineFull -A gnome3.gnome-user-share -A libosinfo -A gnome3.seahorse -A gnome3_18.gnome-user-docs -A gnome3_18.gitg -A gnome3.nautilus -A gnome3.gnome-online-miners -A gnome3.gnome-photos -A gnome3.folks -A uget -A bluefish -A kde4.telepathy.desktop_applets -A qutebrowser -A gnome3.gnome_shell -A gnome3_18.gnome_terminal -A mopidy-soundcloud -A gnome3.gnome-disk-utility -A ekiga -A gnome3_18.libchamplain -A gnome3_18.gdm -A gnome3.gnome-calculator -A eclipses.eclipse-sdk-451 -A pidginmsnpecan -A gnome3_18.devhelp -A gnome3_18.mutter -A webkit -A gnome3_18.gnome-disk-utility -A eclipses.eclipse-sdk-442 -A gnome3_18.folks -A xfce.xfce4-screenshooter -A kde4.kdevelop -A gnome3_18.gnome-tweak-tool -A kde5.plasma-desktop -A gnome3.sushi -A gnome3_18.bijiben -A gio-sharp -A supertux-editor -A gnome3.gdm -A shotwell -A gnome.libgweather -A kde5.dolphin-plugins -A purple-vk-plugin -A gnome3_18.gnome-online-miners -A networkmanager -A eclipses.eclipse-sdk-44 -A gnome3_18.pomodoro -A kde4.telepathy.call_ui -A xfce.xfce4_weather_plugin -A quodlibet-with-gst-plugins -A mailnag -A gnome3.networkmanager_vpnc -A gnome3.rest -A hyena -A gnome3_18.geocode_glib -A osm-gps-map -A qt5.telepathy -A eclipses.eclipse-scala-sdk-40 -A darktable -A gnome3.gnome-software -A tuxguitar -A epiphany -A eclipses.eclipse-sdk-35 -A kde5.yakuake -A gnome3_18.sushi -A gnome3.libzapojit -A gnome3.gnome-weather -A purple-plugin-pack -A gnome3.gvfs -A gnome3.gnome-user-docs -A pidgin-mra -A kde4.rekonq -A gitg -A gnome3.cheese -A monodevelop -A gnome3.devhelp -A mopidy-moped -A telepathy_farstream -A gnome3_18.gnome_online_accounts -A gnome3_18.gnome-maps -A gnome3.gnome-documents -A gnome3.gnome_session -A gnome3_18.gnome-photos -A kde4.libnm-qt -A gnome3.file-roller -A gnome3_18.gnome_shell -A dwb-unwrapped -A gnome3.tracker -A gnome3_18.libzapojit -A vimb -A kde4.krfb -A liferea -A gnome3_18.networkmanagerapplet -A gnome3_18.nautilus -A gupnp -A sound-juicer -A pidgin-opensteamworks -A kde5.powerdevil -A kde4.telepathy.approver -A swt -A gnome3_18.libsoup -A appdata-tools -A firefox-esr -A kde5.dolphin -A vimprobable2-unwrapped -A retrofe -A telegram-purple -A kde5.kscreenlocker -A jumanji -A pidginotr -A gst_all_1.gst-plugins-good -A networkmanager_openconnect -A eclipses.eclipse-sdk-36 -A gnome3.libchamplain -A eclipses.eclipse-platform-452 -A gnome3_18.seahorse -A kde4.telepathy.auth_handler -A gnome3.gpaste -A guitarix -A gnome3_18.networkmanager_vpnc -A gnome3.yelp -A gnome3.networkmanager_pptp -A gnome3.libgdata -A mopidy-youtube -A luakit -A kde4.telepathy.text_ui -A python27Packages.pywebkitgtk -A eclipses.eclipse-sdk-421 -A gnome3.gedit -A linphone -A kde5.plasma-workspace -A eclipses.eclipse-modeling-36 -A pytrainer -A gnome3_18.evolution_data_server -A gupnp_av -A gtk-sharp -A pithos -A gnome3.geary -A gnome3.grilo-plugins -A gnome-sharp -A gnome3_18.gnome-software -A libchamplain -A ostree -A rpm-ostree -A mopidy-gmusic -A pidginosd -A gnome3_18.california -A virt-viewer -A kde4.telepathy.send_file -A qt55.telepathy -A enlightenment.rage -A conkeror -A appstream-glib -A gnucash26 -A gnome3_18.vino -A audio-recorder -A gnome3.gnome-music -A gnome3.gnome_online_accounts -A kde4.kde_runtime -A gnome3_18.gucharmap -A gnome3_18.evolution -A eclipses.eclipse-cpp-45 -A dotnetPackages.MonoAddins -A kde5.kdelibs4support -A dwb -A gnome3_18.gnome_control_center -A xfce.parole -A geoclue2 -A kde5.khotkeys -A mopidy-musicbox-webclient -A uzbl -A areca -A mopidy -A azureus -A mu -A kde4.plasma-nm -A redshift -A kde4.telepathy.kded_integration_module -A gnome.libsoup -A gnome3_18.networkmanager_openconnect -A eclipses.eclipse-sdk-37 -A pinta -A gtk-sharp-3_0 -A eclipses.eclipse-cpp-43 -A gnome3_18.geary -A kde5.kgamma5 -A morituri -A kde5.kio-extras -A networkmanagerapplet -A valum -A pidginsipe -A kde4.telepathy.filetransfer_handler -A midori -A pdfmod -A eclipses.eclipse-platform -A cutegram -A openmodelica -A gnome3.vino -A alarm-clock-applet -A libnice -A gnome3_18.grilo -A networkmanager_vpnc -A gnome3.libgweather -A gnome3_18.gnome-calendar -A gnome3_18.gvfs -A kde5.kmenuedit -A font-manager -A kde5.kde-cli-tools -A baresip -A telepathy_haze -A gnome3.grilo -A notify-sharp -A gnome3.webkitgtk24x -A kde5.kdeplasma-addons -A purple-hangouts -A xmonad_log_applet_gnome2 -A miro -A gnome3_18.networkmanager_pptp -A kde4.telepathy.common_internals -A gnome3_18.gnome-contacts -A kde4.telepathy.contact_runner -A gnome3.gnome-tweak-tool -A gtk-sharp-beans -A vimprobable2 -A eclipses.eclipse-cpp-44 -A gnome3.gnome_control_center -A eclipses.eclipse-sdk-422 -A gupnp_igd -A kde5.startkde -A gnome3_18.libgdata -A telepathy_salut -A ario -A xiphos -A gnome3_18.cheese -A eclipses.eclipse-cpp-37 -A gnome3.gnome_terminal -A gnome3_18.empathy -A gnome3_18.gnome-user-share -A networkmanager_pptp -A gnome3_18.gnome-boxes -A gnome3_18.yelp -A gtkmozembedsharp -A farstream -A gnome3.totem-pl-parser -A enlightenment.evas -A mono-addins -A gnome3_18.gnome_session -A skype4pidgin -A kde5.ksysguard -A gupnp-tools -A pidgin -A webkitgtk2 -A gnome3.evolution -A kde4.krdc -A kde5.kinfocenter -A gnome3.networkmanager_openconnect -A kde5.gwenview -A kde4.digikam -A gnome3.networkmanager_l2tp -A gnome3_18.gfbgraph -A gnome3.networkmanager_openvpn -A gnome3_18.gnome-music -A gajim -A gnome3_18.libgweather -A kde5.kile -A gnome3_18.tracker -A gnome3_18.networkmanager_openvpn -A gnome3.gucharmap -A gnome-mpv -A eclipses.eclipse-cpp-36 -A gnome3_18.rest -A kde5.kwin -A gnome3.gfbgraph -A gnome3.bijiben -A eclipses.eclipse-platform-45 -A gnome3.networkmanagerapplet -A mkcast -A gssdp -A gnome3_18.gnome_settings_daemon -A gnome3.gnome_settings_daemon -A pitivi -A networkmanager_openvpn -A midori-unwrapped -A gnome3.gnome-clocks -A gmpc -A spice_gtk -A gnome3_18.gedit -A toxprpl -A pidginwindowmerge -A farsight2 -A gnome3.totem -A pidginlatex -A gnome3_18.totem -A gnome3.gnome-maps -A kde5.konsole -A brasero-original -A gnome3_18.gnome-clocks -A gnome3.gnome-calendar -A mopidy-mopify -A kde5.baloo-widgets -A gnome3_18.epiphany -A kazam -A eclipses.eclipse-sdk-431 -A evolution_data_server -A kde5.khelpcenter -A kde4.telepathy.accounts_kcm -A surf -A osmo -A gnome3.webkitgtk -A gnome3.geocode_glib -A gnome3.gnome-boxes -A kde4.telepathy.contact_list -A gnome.gnome_control_center /home/travis/.nox/nixpkgs" failed

The command "./maintainers/scripts/travis-nox-review-pr.sh pr" exited with 1.

Done. Your build exited with 1.
```
