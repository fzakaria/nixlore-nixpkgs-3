From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] x264: 20170731-2245 -> 20190517-2245; add myself as maintainer
Date: Sun, 19 May 2019 12:50:23 +0000
Message-ID: <61683.c493754273@nixpkgs.nixlore.dev>
In-Reply-To: <61683@nixpkgs.nixlore.dev>
References: <61683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61683#issuecomment-493754273
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ofBorg built and tested ffmpeg + handbrake :ballot_box_with_check:

Tested some more reverse-deps on my end:
Result of `nix-review pr 61683` [1](https://github.com/Mic92/nix-review)

  3 package were build:
- opal (adoptopenjdk-hotspot-bin-11 ,adoptopenjdk-jre-hotspot-bin-11 ,amarok-kf5 ,bitwig-studio2 ,ffmpeg_2_8 ,ffmpeg_3 ,ffmpeg_3_4 ,freerdpUnstable ,gnome3.empathy ,gnome3.epiphany ,gnome3.evince ,gnome3.gnome-tweak-tool ,gnome3.gnome_control_center ,gnome3.gnome_session ,gnome3.gnome_shell ,gnome3.gnome_terminal ,kdeApplications.dolphin ,kdeApplications.dragon ,kdeApplications.ffmpegthumbs ,kdeApplications.gwenview ,kdeApplications.k3b ,kdeApplications.kdenlive ,kdeApplications.kfind ,kdeApplications.krdc ,kdeFrameworks.baloo ,kdeFrameworks.kfilemetadata ,libsForQt512.baloo ,libsForQt512.kfilemetadata ,libsForQt512.khotkeys ,libsForQt512.libopenshot ,libsForQt512.libqtav ,libsForQt512.mlt ,libsForQt512.phonon-backend-gstreamer ,libsForQt512.phonon-backend-vlc ,libsForQt512.telepathy ,libsForQt512.vlc ,plasma5.kde-cli-tools ,plasma5.kdeplasma-addons ,libsForQt5.khotkeys ,plasma5.kmenuedit ,plasma5.plasma-desktop ,plasma5.plasma-workspace ,plasma5.powerdevil ,gnome3.rhythmbox ,plasma5.systemsettings ,libsForQt5.vlc ,vlc_qt5 ,winePackages.full ,plasma5.xdg-desktop-portal-kde ,xfce4-12.parole ,xfceUnstable.tumbler ,python37Packages.youtube-dl)
  - transcode (adoptopenjdk-hotspot-bin-11 ,adoptopenjdk-jre-hotspot-bin-11 ,amarok-kf5 ,bitwig-studio2 ,ffmpeg_2_8 ,ffmpeg_3 ,ffmpeg_3_4 ,freerdpUnstable ,gnome3.empathy ,gnome3.epiphany ,gnome3.evince ,gnome3.gnome-tweak-tool ,gnome3.gnome_control_center ,gnome3.gnome_session ,gnome3.gnome_shell ,gnome3.gnome_terminal ,kdeApplications.dolphin ,kdeApplications.dragon ,kdeApplications.ffmpegthumbs ,kdeApplications.gwenview ,kdeApplications.k3b ,kdeApplications.kdenlive ,kdeApplications.kfind ,kdeApplications.krdc ,kdeFrameworks.baloo ,kdeFrameworks.kfilemetadata ,libsForQt512.baloo ,libsForQt512.kfilemetadata ,libsForQt512.khotkeys ,libsForQt512.libopenshot ,libsForQt512.libqtav ,libsForQt512.mlt ,libsForQt512.phonon-backend-gstreamer ,libsForQt512.phonon-backend-vlc ,libsForQt512.telepathy ,libsForQt512.vlc ,plasma5.kde-cli-tools ,plasma5.kdeplasma-addons ,libsForQt5.khotkeys ,plasma5.kmenuedit ,plasma5.plasma-desktop ,plasma5.plasma-workspace ,plasma5.powerdevil ,gnome3.rhythmbox ,plasma5.systemsettings ,libsForQt5.vlc ,vlc_qt5 ,winePackages.full ,plasma5.xdg-desktop-portal-kde ,xfce4-12.parole ,xfceUnstable.tumbler ,python37Packages.youtube-dl)
  - x264 (adoptopenjdk-hotspot-bin-11 ,adoptopenjdk-jre-hotspot-bin-11 ,amarok-kf5 ,bitwig-studio2 ,ffmpeg_2_8 ,ffmpeg_3 ,ffmpeg_3_4 ,freerdpUnstable ,gnome3.empathy ,gnome3.epiphany ,gnome3.evince ,gnome3.gnome-tweak-tool ,gnome3.gnome_control_center ,gnome3.gnome_session ,gnome3.gnome_shell ,gnome3.gnome_terminal ,kdeApplications.dolphin ,kdeApplications.dragon ,kdeApplications.ffmpegthumbs ,kdeApplications.gwenview ,kdeApplications.k3b ,kdeApplications.kdenlive ,kdeApplications.kfind ,kdeApplications.krdc ,kdeFrameworks.baloo ,kdeFrameworks.kfilemetadata ,libsForQt512.baloo ,libsForQt512.kfilemetadata ,libsForQt512.khotkeys ,libsForQt512.libopenshot ,libsForQt512.libqtav ,libsForQt512.mlt ,libsForQt512.phonon-backend-gstreamer ,libsForQt512.phonon-backend-vlc ,libsForQt512.telepathy ,libsForQt512.vlc ,plasma5.kde-cli-tools ,plasma5.kdeplasma-addons ,libsForQt5.khotkeys ,plasma5.kmenuedit ,plasma5.plasma-desktop ,plasma5.plasma-workspace ,plasma5.powerdevil ,gnome3.rhythmbox ,plasma5.systemsettings ,libsForQt5.vlc ,vlc_qt5 ,winePackages.full ,plasma5.xdg-desktop-portal-kde ,xfce4-12.parole ,xfceUnstable.tumbler ,python37Packages.youtube-dl)

---
So LGTM apart from nasm location
