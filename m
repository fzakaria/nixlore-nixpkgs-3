From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Remove old GStreamer
Date: Sat, 20 Jun 2020 19:18:07 +0000
Message-ID: <39975.c647035507@nixpkgs.nixlore.dev>
In-Reply-To: <39975@nixpkgs.nixlore.dev>
References: <39975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39975#issuecomment-647035507
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
nixos/modules/services/x11/desktop-managers/plasma5.nix
pkgs/applications/kde/dragon.nix
pkgs/applications/kde/kdenlive.nix
pkgs/applications/misc/pdfpc/default.nix
pkgs/applications/misc/workrave/default.nix
pkgs/applications/networking/browsers/vivaldi/default.nix
pkgs/applications/networking/instant-messengers/gajim/default.nix
pkgs/applications/networking/mailreaders/thunderbird-bin/default.nix
pkgs/applications/networking/remote/freerdp/default.nix
pkgs/desktops/gnome-3/core/rygel/add-option-for-installation-sysconfdir.patch
pkgs/desktops/xfce/applications/xfce4-volumed/default.nix
pkgs/development/compilers/orc/default.nix
pkgs/development/haskell-modules/configuration-hackage2nix.yaml
pkgs/development/libraries/aravis/default.nix
pkgs/development/libraries/farstream/default.nix
pkgs/development/libraries/gstreamer/bad/default.nix
pkgs/development/libraries/gstreamer/base/default.nix
pkgs/development/libraries/gstreamer/core/default.nix
pkgs/development/libraries/gstreamer/core/setup-hook.sh
pkgs/development/libraries/gstreamer/default.nix
pkgs/development/libraries/gstreamer/ges/default.nix
pkgs/development/libraries/gstreamer/good/default.nix
pkgs/development/libraries/gstreamer/legacy/gnonlin/default.nix
pkgs/development/libraries/gstreamer/legacy/gst-plugins-bad/default.nix
pkgs/development/libraries/gstreamer/legacy/gst-plugins-base/default.nix
pkgs/development/libraries/gstreamer/legacy/gst-plugins-good/default.nix
pkgs/development/libraries/gstreamer/legacy/gst-plugins-ugly/default.nix
pkgs/development/libraries/gstreamer/legacy/gst-python/default.nix
pkgs/development/libraries/gstreamer/legacy/gstreamer/default.nix
pkgs/development/libraries/gstreamer/legacy/gstreamermm/default.nix
pkgs/development/libraries/gstreamer/legacy/gstreamer/setup-hook.sh
pkgs/development/libraries/gstreamer/libav/default.nix
pkgs/development/libraries/gstreamer/rtsp-server/default.nix
pkgs/development/libraries/gstreamer/ugly/default.nix
pkgs/development/libraries/gstreamer/vaapi/default.nix
pkgs/development/libraries/gstreamer/validate/default.nix
pkgs/development/libraries/gtkd/paths.d
pkgs/development/libraries/libextractor/gst-hardcode-plugins.patch
pkgs/development/libraries/phonon/backends/gst-plugin-paths.patch
pkgs/development/libraries/qt-4.x/4.8/default.nix
pkgs/development/libraries/qt-5/5.12/default.nix
pkgs/development/libraries/qt-5/modules/qtmultimedia.nix
pkgs/development/libraries/wxwidgets/2.8/default.nix
pkgs/development/libraries/wxwidgets/2.9/default.nix
pkgs/development/libraries/wxwidgets/3.0/default.nix
pkgs/development/libraries/wxwidgets/3.1/default.nix
pkgs/development/python-modules/gst-python/default.nix
pkgs/development/python-modules/wxPython/4.0.nix
pkgs/misc/emulators/wine/default.nix
pkgs/servers/home-assistant/component-packages.nix
pkgs/tools/audio/liquidsoap/full.nix
pkgs/tools/graphics/swfdec/default.nix
pkgs/tools/networking/gmrender-resurrect/default.nix
pkgs/top-level/aliases.nix
pkgs/top-level/wine-packages.nix
```

Seems like the big part of what is left - is in Qt/KDE.
