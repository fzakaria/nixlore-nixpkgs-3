From: "minemax-ua" <minemax-ua@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: transmission-remote-gtk missing icons
Date: Mon, 21 Sep 2020 05:06:33 +0000
Message-ID: <84983.c695901616@nixpkgs.nixlore.dev>
In-Reply-To: <84983@nixpkgs.nixlore.dev>
References: <84983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84983#issuecomment-695901616
X-GitHub-Login: minemax-ua
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a similar issue.
![transmission-gtk](https://user-images.githubusercontent.com/4438031/93734276-43af5980-fbe1-11ea-97f0-81c5b678379b.png)

`Package: transmission-gtk
Version: 3.00-1
Priority: optional
Section: net
Source: transmission
Maintainer: Sandro Tosi <morph@debian.org>
Installed-Size: 3,683 kB
Depends: transmission-common (= 3.00-1), libayatana-appindicator3-1 (>= 0.4.90), libc6 (>= 2.29), libcurl4 (>= 7.18.0), libevent-2.1-7 (>= 2.1.8-stable), libgdk-pixbuf2.0-0 (>= 2.25.2), libglib2.0-0 (>= 2.37.3), libgtk-3-0 (>= 3.21.5), libminiupnpc17 (>= 1.9.20140610), libnatpmp1 (>= 20150609), libpango-1.0-0 (>= 1.14.0), libssl1.1 (>= 1.1.0), zlib1g (>= 1:1.1.4)
Recommends: xdg-utils
Homepage: https://transmissionbt.com/
Tag: implemented-in::c, interface::graphical, interface::x11,
 network::client, protocol::bittorrent, role::program,
 scope::application, uitoolkit::gtk, use::downloading, x11::application
Download-Size: 741 kB
APT-Manual-Installed: yes
APT-Sources: http://deb.debian.org/debian bullseye/main amd64 Packages
Description: lightweight BitTorrent client (GTK+ interface)
`
