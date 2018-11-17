From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] procdump: init at 1.0.1
Date: Sat, 17 Nov 2018 15:24:54 +0000
Message-ID: <50435.c439625054@nixpkgs.nixlore.dev>
In-Reply-To: <50435@nixpkgs.nixlore.dev>
References: <50435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50435#issuecomment-439625054
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50435&attempt_id=ca89ce1d-4c97-4511-bded-dc9664252875)

Attempted: procdump

Partial log (click to expand)
```
cp procdump.1 /nix/store/cgngs95ri198ip74iqphf1gmxfmri1bp-procdump-1.0.1/share/man/man1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/cgngs95ri198ip74iqphf1gmxfmri1bp-procdump-1.0.1
shrinking /nix/store/cgngs95ri198ip74iqphf1gmxfmri1bp-procdump-1.0.1/bin/procdump
gzipping man pages under /nix/store/cgngs95ri198ip74iqphf1gmxfmri1bp-procdump-1.0.1/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/cgngs95ri198ip74iqphf1gmxfmri1bp-procdump-1.0.1/bin
patching script interpreter paths in /nix/store/cgngs95ri198ip74iqphf1gmxfmri1bp-procdump-1.0.1
checking for references to /build in /nix/store/cgngs95ri198ip74iqphf1gmxfmri1bp-procdump-1.0.1...
/nix/store/cgngs95ri198ip74iqphf1gmxfmri1bp-procdump-1.0.1
```
