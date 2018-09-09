From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vkquake: fix build
Date: Sun, 09 Sep 2018 14:09:49 +0000
Message-ID: <46391.c419718529@nixpkgs.nixlore.dev>
In-Reply-To: <46391@nixpkgs.nixlore.dev>
References: <46391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46391#issuecomment-419718529
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46391&attempt_id=a1e3456a-72ff-4b3c-b899-07a49d6d08c3)

Attempted: vkquake

Partial log (click to expand)
```
install flags: SHELL=/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/bash prefix=\$\(out\) bindir=\$\(out\)/bin install
install /build/source/Quake/vkquake /nix/store/ba4kwymdf4p1b200g1nzmfbibsgp93an-vkquake-1.00.0/bin/vkquake
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ba4kwymdf4p1b200g1nzmfbibsgp93an-vkquake-1.00.0
shrinking /nix/store/ba4kwymdf4p1b200g1nzmfbibsgp93an-vkquake-1.00.0/bin/vkquake
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ba4kwymdf4p1b200g1nzmfbibsgp93an-vkquake-1.00.0/bin
patching script interpreter paths in /nix/store/ba4kwymdf4p1b200g1nzmfbibsgp93an-vkquake-1.00.0
checking for references to /build in /nix/store/ba4kwymdf4p1b200g1nzmfbibsgp93an-vkquake-1.00.0...
/nix/store/ba4kwymdf4p1b200g1nzmfbibsgp93an-vkquake-1.00.0
```
