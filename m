From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Flatpak
Date: Thu, 10 May 2018 18:23:20 +0000
Message-ID: <33371.c388141052@nixpkgs.nixlore.dev>
In-Reply-To: <33371@nixpkgs.nixlore.dev>
References: <33371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33371#issuecomment-388141052
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.33371&attempt_id=cc4af685-af5e-4d9a-973d-8fbb9c082341)

Attempted: flatpak, flatpak-builder, xdg-desktop-portal, xdg-desktop-portal-gtk

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/x6c0kc0cd3mzjjlq9y3lqay7vknry928-xdg-desktop-portal-gtk-0.10
shrinking /nix/store/x6c0kc0cd3mzjjlq9y3lqay7vknry928-xdg-desktop-portal-gtk-0.10/libexec/xdg-desktop-portal-gtk
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/x6c0kc0cd3mzjjlq9y3lqay7vknry928-xdg-desktop-portal-gtk-0.10/lib  /nix/store/x6c0kc0cd3mzjjlq9y3lqay7vknry928-xdg-desktop-portal-gtk-0.10/libexec
patching script interpreter paths in /nix/store/x6c0kc0cd3mzjjlq9y3lqay7vknry928-xdg-desktop-portal-gtk-0.10
checking for references to /build in /nix/store/x6c0kc0cd3mzjjlq9y3lqay7vknry928-xdg-desktop-portal-gtk-0.10...
/nix/store/wsa31554sk46xm1szrm2nil3fb6qr4yz-flatpak-0.11.3
/nix/store/skrymb6srvqrbsvzc0i1b3icfn2i01in-flatpak-builder-0.10.9
/nix/store/51j1m60k61hhirc5nf6dfc9knjxpja7q-xdg-desktop-portal-0.10
/nix/store/x6c0kc0cd3mzjjlq9y3lqay7vknry928-xdg-desktop-portal-gtk-0.10
```
