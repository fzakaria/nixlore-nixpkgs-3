From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deepin-wallpapers: init at 1.7.5; deepin-desktop-schemas: init at 3.2.18.7
Date: Sat, 13 Oct 2018 21:25:04 +0000
Message-ID: <48334.c429576492@nixpkgs.nixlore.dev>
In-Reply-To: <48334@nixpkgs.nixlore.dev>
References: <48334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48334#issuecomment-429576492
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48334&attempt_id=a953222e-fdd6-4b84-8f01-78899be62597)

Attempted: deepin.deepin-wallpapers, deepin.deepin-desktop-schemas

Partial log (click to expand)
```
installing
install flags: SHELL=/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/bash PREFIX=\$\(out\) install
mkdir -p /nix/store/qhkrwgl0mzv74x408iawinxnjgrf3dnj-deepin-desktop-schemas-3.2.18.7/share/glib-2.0/schemas
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/qhkrwgl0mzv74x408iawinxnjgrf3dnj-deepin-desktop-schemas-3.2.18.7
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/qhkrwgl0mzv74x408iawinxnjgrf3dnj-deepin-desktop-schemas-3.2.18.7
checking for references to /build in /nix/store/qhkrwgl0mzv74x408iawinxnjgrf3dnj-deepin-desktop-schemas-3.2.18.7...
/nix/store/3ak9khrxb1p63rkb7j8bs5vxqarpmcpg-deepin-wallpapers-1.7.5
/nix/store/qhkrwgl0mzv74x408iawinxnjgrf3dnj-deepin-desktop-schemas-3.2.18.7
```
