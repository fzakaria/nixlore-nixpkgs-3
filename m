From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_gnome3:_3.26_=E2=86=92_3.28?=
Date: Tue, 20 Mar 2018 14:48:31 +0000
Message-ID: <36893.c374625405@nixpkgs.nixlore.dev>
In-Reply-To: <36893@nixpkgs.nixlore.dev>
References: <36893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36893#issuecomment-374625405
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. The `adwaita-icon-theme`’s “Can't load file: Unrecognized image file format” error seems to be preceded by a call to `/nix/store/mwdc5icfvvxk054l3awrdfs99q3dniz6-gtk+3-3.22.29-dev/bin/gtk-encode-symbolic-svg`. Maybe that needs to be wrapped like `gdk_pixbuf`.
2. Hmm, I thought they ported to libnm https://github.com/GNOME/gnome-shell/blob/3.28.0/NEWS#L29
3. Not sure what else to do about it other than opening an upstream bug.
