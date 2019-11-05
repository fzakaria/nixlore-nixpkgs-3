From: "bb010g" <bb010g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gst-launch-1.0 needs glib-networking for SSL/TLS support
Date: Tue, 05 Nov 2019 03:10:30 +0000
Message-ID: <72579.c549644178@nixpkgs.nixlore.dev>
In-Reply-To: <72579@nixpkgs.nixlore.dev>
References: <72579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72579#issuecomment-549644178
X-GitHub-Login: bb010g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This also is showing up for me on `gnome3.gnome-boxes`.

```
(gnome-boxes:10211): Boxes-WARNING **: 19:05:18.627: downloader.vala:212: Error loading logo file 'https://gitlab.gnome.org/GNOME/gnome-boxes-logos/raw/master/logos/ubuntu.svg': TLS/SSL support not available; install glib-networking
(gnome-boxes:10211): Boxes-WARNING **: 19:05:18.627: downloader.vala:212: Error loading logo file 'https://gitlab.gnome.org/GNOME/gnome-boxes-logos/raw/master/logos/ubuntu.svg': TLS/SSL support not available; install glib-networking
(gnome-boxes:10211): Boxes-WARNING **: 19:05:18.754: downloader.vala:212: Error loading logo file 'https://gitlab.gnome.org/GNOME/gnome-boxes-logos/raw/master/logos/debian.svg': TLS/SSL support not available; install glib-networking
(gnome-boxes:10211): Boxes-WARNING **: 19:05:18.754: downloader.vala:212: Error loading logo file 'https://gitlab.gnome.org/GNOME/gnome-boxes-logos/raw/master/logos/debian.svg': TLS/SSL support not available; install glib-networking
(gnome-boxes:10211): Boxes-WARNING **: 19:05:18.755: downloader.vala:212: Error loading logo file 'https://gitlab.gnome.org/GNOME/gnome-boxes-logos/raw/master/logos/opensuse.svg': TLS/SSL support not available; install glib-networking
(gnome-boxes:10211): Boxes-WARNING **: 19:05:18.755: downloader.vala:212: Error loading logo file 'https://gitlab.gnome.org/GNOME/gnome-boxes-logos/raw/master/logos/opensuse.svg': TLS/SSL support not available; install glib-networking
(gnome-boxes:10211): Boxes-WARNING **: 19:05:18.958: downloader.vala:212: Error loading logo file 'https://gitlab.gnome.org/GNOME/gnome-boxes-logos/raw/master/logos/silverblue.svg': TLS/SSL support not available; install glib-networking
(gnome-boxes:10211): Boxes-WARNING **: 19:05:18.958: downloader.vala:212: Error loading logo file 'https://gitlab.gnome.org/GNOME/gnome-boxes-logos/raw/master/logos/silverblue.svg': TLS/SSL support not available; install glib-networking
(gnome-boxes:10211): Boxes-WARNING **: 19:05:18.960: downloader.vala:212: Error loading logo file 'https://gitlab.gnome.org/GNOME/gnome-boxes-logos/raw/master/logos/fedora.svg': TLS/SSL support not available; install glib-networking
(gnome-boxes:10211): Boxes-WARNING **: 19:05:18.960: downloader.vala:212: Error loading logo file 'https://gitlab.gnome.org/GNOME/gnome-boxes-logos/raw/master/logos/fedora.svg': TLS/SSL support not available; install glib-networking
(gnome-boxes:10211): Boxes-WARNING **: 19:05:19.040: downloader.vala:212: Error loading logo file 'https://gitlab.gnome.org/GNOME/gnome-boxes-logos/raw/master/logos/redhat.svg': TLS/SSL support not available; install glib-networking
(gnome-boxes:10211): Boxes-WARNING **: 19:05:19.040: downloader.vala:212: Error loading logo file 'https://gitlab.gnome.org/GNOME/gnome-boxes-logos/raw/master/logos/redhat.svg': TLS/SSL support not available; install glib-networking
```
