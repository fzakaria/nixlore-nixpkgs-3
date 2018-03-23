From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libdvdread: 5.0.3 -> 6.0.0
Date: Fri, 23 Mar 2018 16:54:18 +0000
Message-ID: <37662.c375731198@nixpkgs.nixlore.dev>
In-Reply-To: <37662@nixpkgs.nixlore.dev>
References: <37662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37662#issuecomment-375731198
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, this is quite a large set of indirect changes.

@grahamc can I ask ofborg to build all the dependents? Or should I just merge and hope for the best :)

(so I would ask `build alarm-clock-applet anki audio-recorder banshee baresip beets bombono bomi brasero brasero-original byzanz cantata clementine cutegram devede dvd-slideshow dvdauthor dvdbackup dvdstyler empathy eolie epiphany frostwire gajim gmtk gnome-mpv gnome3.cheese gnome3.empathy gnome3.epiphany gnome3.gnome-contacts gnome3.gnome-control-center gnome3.gnome-disk-utility gnome3.gnome_control_center gnome3.gpaste gnome3.rhythmbox gnome3.totem gnome_mplayer gradio gst-plugins-bad gst-plugins-ugly gst_all_1.gst-plugins-ugly handbrake k3b k9copy kdeApplications.k3b kdeApplications.kdenlive kdenlive kmplayer kodiPlugins.steam-launcher libdvdnav libdvdread libsForQt5.phonon-backend-gstreamer libsForQt5.phonon-backend-vlc libsForQt5.vlc libsForQt510.phonon-backend-gstreamer libsForQt510.phonon-backend-vlc libsForQt510.vlc linux-steam-integration lsdvd lxdvdrip megaglest minitube mkcast mopidy-iris mopidy-local-images mopidy-local-sqlite mopidy-mopify mopidy-musicbox-webclient mopidy-soundcloud mopidy-spotify-tunigo mopidy-youtube mpc-qt mplayer mpv obs-studio ogmtools phonon-backend-gstreamer phonon-backend-vlc pipelight pithos pitivi python27Packages.kaa-metadata python27Packages.mpv python36Packages.mpv qstopmotion quodlibet quodlibet-full qutebrowser radiotray-ng rhythmbox sayonara sound-juicer steam steam-run steam-run-native tomahawk transcode transcribe translate-shell tribler vlc vlc_npapi vlc_qt5 vobcopy wineStaging xbmcPlugins.steam-launcher xfce.parole xfce4-12.parole`)
