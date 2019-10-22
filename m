From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fdk_aac: 2.0.0 -> 2.0.1
Date: Tue, 22 Oct 2019 08:11:20 +0000
Message-ID: <71562.r305024325@nixpkgs.nixlore.dev>
In-Reply-To: <71562@nixpkgs.nixlore.dev>
References: <71562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71562#pullrequestreview-305024325
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nix-review` passes on NixOS (4 builds broken on master)
diff LGTM

```
[490 built (3 failed), 0.0 MiB DL]
error: build of '/nix/store/yy8xgnfmmy32g442yd2v35cssszdr2l3-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/71562
10 package are marked as broken and were skipped:
gmrender-resurrect mapmap obs-linuxbrowser openmodelica quodlibet quodlibet-full quodlibet-without-gst-plugins quodlibet-xine quodlibet-xine-full transcribe

4 package failed to build:
gnome3.geary lutris lutris-free pipelight

214 package were build:
adapta-gtk-theme almanah aravis areca astroid audio-recorder azureus balsa baresip birdfont bluez-alsa bookworm brasero brasero-original byzanz cawbird chrome-gnome-shell deepin.dde-launcher deepin.dde-session-ui deja-dup denemo dragon dropbox-cli eclipses.eclipse-cpp eclipses.eclipse-java eclipses.eclipse-modeling eclipses.eclipse-platform eclipses.eclipse-scala-sdk eclipses.eclipse-sdk ekiga empathy enlightenment.rage eolie ephemeral epiphany evince evolution-data-server farstream fdk_aac feedreader folks fractal gajim gcompris gfbgraph glom gnome-builder gnome-keysign gnome-online-accounts gnome-photos gnome-podcasts gnome-recipes gnome3.bijiben gnome3.cheese gnome3.devhelp gnome3.evolution gnome3.file-roller gnome3.gnome-applets gnome3.gnome-books gnome3.gnome-boxes gnome3.gnome-calendar gnome3.gnome-contacts gnome3.gnome-control-center gnome3.gnome-documents gnome3.gnome-initial-setup gnome3.gnome-maps gnome3.gnome-music gnome3.gnome-online-miners gnome3.gnome-panel gnome3.gnome-session gnome3.gnome-shell gnome3.gnome-software gnome3.gnome-sound-recorder gnome3.gnome-terminal gnome3.gnome-todo gnome3.gnome-tweaks gnome3.gnome-user-docs gnome3.gnome-user-share grilo-plugins gnome3.gvfs libgdata libgepub libzapojit gnome3.nautilus gnome3.nautilus-python gnome3.pomodoro gnome3.rygel shotwell gnome3.sushi gnome3.totem tracker-miners yelp gnomeExtensions.gsconnect gnucash gnvim gnvim-unwrapped gscrabble gst_all_1.gst-plugins-bad gst_all_1.gst-rtsp-server gst_all_1.gst-vaapi gthumb gtkd haskellPackages.webkit2gtk3-javascriptcore kdenlive libsForQt5.phonon-backend-gstreamer libsForQt5.telepathy libsForQt511.phonon-backend-gstreamer libsForQt511.telepathy liferea liquidsoap lollypop luakit lutris-unwrapped mailnag mate.mate-user-guide meteo midori-unwrapped mopidy-iris mopidy-local-images mopidy-local-sqlite mopidy-mopify mopidy-musicbox-webclient mopidy-soundcloud mopidy-spotify-tunigo mopidy-youtube next next-gtk-webkit notes-up obs-studio obs-wlrobs onboard osmo pantheon.elementary-calendar pantheon.elementary-camera pantheon.elementary-capnet-assist pantheon.elementary-code pantheon.elementary-greeter pantheon.elementary-gsettings-schemas pantheon.elementary-music pantheon.elementary-photos pantheon.elementary-session-settings pantheon.elementary-videos pantheon.extra-elementary-contracts pantheon.notes-up pantheon.switchboard-plug-a11y pantheon.switchboard-plug-onlineaccounts pantheon.switchboard-with-plugs pantheon.wingpanel-indicator-datetime pantheon.wingpanel-with-indicators parlatype phonon-backend-gstreamer pidgin pidgin-carbons pidgin-latex pidgin-mra pidgin-msn-pecan pidgin-opensteamworks pidgin-osd pidgin-otr pidgin-sipe pidgin-skypeweb pidgin-window-merge pidgin-xmpp-receipts pithos pitivi playonlinux pulseaudio-modules-bt pulseeffects purple-discord purple-facebook purple-hangouts purple-lurch purple-matrix purple-plugin-pack purple-slack purple-vk-plugin purple-xmpp-http-upload python27Packages.wxPython_4_0 python37Packages.wxPython_4_0 python38Packages.wxPython_4_0 pytrainer quilter qutebrowser radiotray-ng rednotebook run-scaled sayonara skype4pidgin sound-juicer surf surf-display swt telegram-purple telepathy-farstream telepathy-haze telepathy-qt termplay tilix toxprpl tuxguitar ulauncher vimb-unwrapped vocal vuze wine wine-staging wineWowPackages.full winetricks xfce.parole xfce4-14.parole xiphos xmonad_log_applet xpra yaxg
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
