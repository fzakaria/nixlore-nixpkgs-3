From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Flatpak
Date: Tue, 15 May 2018 11:30:50 +0000
Message-ID: <33371.c389134188@nixpkgs.nixlore.dev>
In-Reply-To: <33371@nixpkgs.nixlore.dev>
References: <33371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33371#issuecomment-389134188
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.33371&attempt_id=28c3266c-66b3-4545-a285-21cfce04b29a)

Attempted: flatpak, flatpak-builder, gnome3.gnome-software, xdg-desktop-portal, xdg-desktop-portal-gtk

Partial log (click to expand)
```
shrinking /nix/store/9aafq37xfr9a6q4q6bag6g3vfkk76mfa-xdg-desktop-portal-gtk-0.11/libexec/xdg-desktop-portal-gtk
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9aafq37xfr9a6q4q6bag6g3vfkk76mfa-xdg-desktop-portal-gtk-0.11/lib  /nix/store/9aafq37xfr9a6q4q6bag6g3vfkk76mfa-xdg-desktop-portal-gtk-0.11/libexec
patching script interpreter paths in /nix/store/9aafq37xfr9a6q4q6bag6g3vfkk76mfa-xdg-desktop-portal-gtk-0.11
checking for references to /build in /nix/store/9aafq37xfr9a6q4q6bag6g3vfkk76mfa-xdg-desktop-portal-gtk-0.11...
/nix/store/4q8zlfq383gz6n91vlh9wzxr76v4n13m-flatpak-0.11.7
/nix/store/15zk9y06l2yz3bndwj7d1b8qfkin7x1q-flatpak-builder-0.10.10
/nix/store/xxbmr0qg39ag6srb8wvg7ydibva5742h-gnome-software-3.28.1
/nix/store/ymxjiqd4px3y27x6bj61w7gpivrzx6ji-xdg-desktop-portal-0.11
/nix/store/9aafq37xfr9a6q4q6bag6g3vfkk76mfa-xdg-desktop-portal-gtk-0.11
```
