From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Add check phase to ninja setup hook
Date: Tue, 20 Nov 2018 22:00:26 +0000
Message-ID: <50527.c440444725@nixpkgs.nixlore.dev>
In-Reply-To: <50527@nixpkgs.nixlore.dev>
References: <50527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50527#issuecomment-440444725
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50527&attempt_id=62ed356c-19e7-41ee-95e6-2691177df82b)

Attempted: cmark, at-spi2-atk

Partial log (click to expand)
```
checking for references to /build/ in /nix/store/g610yh13619ac0k35nd2r4kgcpp4q2nk-dbus-1.12.10-lib...
shrinking RPATHs of ELF executables and libraries in /nix/store/d2p8adj78ga9zr6bbwddn8r7xmm89498-dbus-1.12.10-doc
strip is /nix/store/j13c9z0z495wxdc97if8z451x53m1j25-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/d2p8adj78ga9zr6bbwddn8r7xmm89498-dbus-1.12.10-doc
checking for references to /build/ in /nix/store/d2p8adj78ga9zr6bbwddn8r7xmm89498-dbus-1.12.10-doc...
Moving /nix/store/hizdfbiand4709p71fh2v7h4ahm43h9f-dbus-1.12.10/bin/dbus-launch to /nix/store/g610yh13619ac0k35nd2r4kgcpp4q2nk-dbus-1.12.10-lib/bin/dbus-launch
rmdir: failed to remove '/nix/store/hizdfbiand4709p71fh2v7h4ahm43h9f-dbus-1.12.10/bin': Directory not empty
cannot build derivation '/nix/store/4vw4jnlz2jhq3958vm0r33dp2z60zbw6-at-spi2-core-2.28.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/1zll3pp7nk9znrwdlvg33sls3ivj20qg-at-spi2-atk-2.26.2.drv': 2 dependencies couldn't be built
error: build of '/nix/store/1zll3pp7nk9znrwdlvg33sls3ivj20qg-at-spi2-atk-2.26.2.drv' failed
```
