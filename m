From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Flatpak
Date: Tue, 15 May 2018 11:24:40 +0000
Message-ID: <33371.c389132807@nixpkgs.nixlore.dev>
In-Reply-To: <33371@nixpkgs.nixlore.dev>
References: <33371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33371#issuecomment-389132807
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.33371&attempt_id=d5cbdc29-099a-4711-8e3a-4a5d3d863d5a)

Attempted: flatpak, flatpak-builder, gnome3.gnome-software, xdg-desktop-portal, xdg-desktop-portal-gtk

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/i869w73vh1g1xakcvkl6dmjvsp2319mx-flatpak-builder-0.10.10-man
gzipping man pages under /nix/store/i869w73vh1g1xakcvkl6dmjvsp2319mx-flatpak-builder-0.10.10-man/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/i869w73vh1g1xakcvkl6dmjvsp2319mx-flatpak-builder-0.10.10-man
checking for references to /build in /nix/store/i869w73vh1g1xakcvkl6dmjvsp2319mx-flatpak-builder-0.10.10-man...
/nix/store/47qnd74gyfgpphy47ad1w3ag25ap9rzf-flatpak-0.11.7
/nix/store/pj8gzxjwhgdpda63caas5v9a03xvwrjj-flatpak-builder-0.10.10
/nix/store/9jkvcaxj7gvs451h8822pwm03x006gb7-gnome-software-3.28.1
/nix/store/fq2lgygl84swnlx34zqnzy27qz95vkvk-xdg-desktop-portal-0.11
/nix/store/cr2d72nj7baan815qxzpwr3sc9dh5g78-xdg-desktop-portal-gtk-0.11
```
