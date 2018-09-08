From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vkquake: fix build
Date: Sat, 08 Sep 2018 20:28:00 +0000
Message-ID: <46391.c419670720@nixpkgs.nixlore.dev>
In-Reply-To: <46391@nixpkgs.nixlore.dev>
References: <46391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46391#issuecomment-419670720
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46391&attempt_id=d29e3c41-aadd-4dd4-885e-e6bf36b96521)

Attempted: vkquake

Partial log (click to expand)
```
install flags: SHELL=/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash prefix=\$\(out\) bindir=\$\(out\)/bin install
install /build/source/Quake/vkquake /nix/store/3bbnq39197w4a674vczv5ksjfp1r44qd-vkquake-1.00.0/bin/vkquake
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/3bbnq39197w4a674vczv5ksjfp1r44qd-vkquake-1.00.0
shrinking /nix/store/3bbnq39197w4a674vczv5ksjfp1r44qd-vkquake-1.00.0/bin/vkquake
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/3bbnq39197w4a674vczv5ksjfp1r44qd-vkquake-1.00.0/bin
patching script interpreter paths in /nix/store/3bbnq39197w4a674vczv5ksjfp1r44qd-vkquake-1.00.0
checking for references to /build in /nix/store/3bbnq39197w4a674vczv5ksjfp1r44qd-vkquake-1.00.0...
/nix/store/3bbnq39197w4a674vczv5ksjfp1r44qd-vkquake-1.00.0
```
