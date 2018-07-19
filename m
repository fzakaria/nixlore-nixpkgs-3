From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Avoid using aliases, disallow aliases in release
Date: Thu, 19 Jul 2018 03:36:59 +0000
Message-ID: <43692.c406144362@nixpkgs.nixlore.dev>
In-Reply-To: <43692@nixpkgs.nixlore.dev>
References: <43692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43692#issuecomment-406144362
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nox-review` says this affects a number of hashes:
````
Building in /tmp/nox-review-c3_yry0d: libproxy libreoffice-still eclipses.eclipse-platform mopidy-local-sqlite mopidy python27Packages.qscintilla jack2 brltty python27Packages.keyring system_config_printer gnome3.gnome-contacts python36Packages.libvirt quodlibet-xine gpodder gthumb gnuradio-ais cwiid plasma-desktop networkmanager_openconnect <...etc...>
````
