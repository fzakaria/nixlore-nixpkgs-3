From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Flatpak
Date: Thu, 10 May 2018 18:16:43 +0000
Message-ID: <33371.c388139050@nixpkgs.nixlore.dev>
In-Reply-To: <33371@nixpkgs.nixlore.dev>
References: <33371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33371#issuecomment-388139050
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.33371&attempt_id=dae2f230-b46f-4fc1-b018-a641c9af02ea)

Attempted: flatpak, flatpak-builder, xdg-desktop-portal, xdg-desktop-portal-gtk

Partial log (click to expand)
```
checking for references to /build in /nix/store/vxc3yb79zf4ny4rw96jmaiby9bb9f751-flatpak-builder-0.10.9-doc...
shrinking RPATHs of ELF executables and libraries in /nix/store/dyca1g9dmdn3zxmrfkd5fbr40nwn4h6q-flatpak-builder-0.10.9-man
gzipping man pages under /nix/store/dyca1g9dmdn3zxmrfkd5fbr40nwn4h6q-flatpak-builder-0.10.9-man/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/dyca1g9dmdn3zxmrfkd5fbr40nwn4h6q-flatpak-builder-0.10.9-man
checking for references to /build in /nix/store/dyca1g9dmdn3zxmrfkd5fbr40nwn4h6q-flatpak-builder-0.10.9-man...
/nix/store/yrgqsxibb963isznz3c7prkf7ilc89p0-flatpak-0.11.3
/nix/store/irazafnyrrxalyzqgxkmg8qa0s95nlcm-flatpak-builder-0.10.9
/nix/store/j2570a76d259armzsb03z1shmz3vgz61-xdg-desktop-portal-0.10
/nix/store/ak1v9bajvq1mp2gr5zacr8m9zd2dfkh2-xdg-desktop-portal-gtk-0.10
```
