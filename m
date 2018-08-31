From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ethtool: 4.17 -> 4.18
Date: Fri, 31 Aug 2018 01:29:09 +0000
Message-ID: <45833.c417520360@nixpkgs.nixlore.dev>
In-Reply-To: <45833@nixpkgs.nixlore.dev>
References: <45833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45833#issuecomment-417520360
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45833&attempt_id=bb765bb2-c900-4ba2-93cc-397cb7987cb3)

Attempted: ethtool

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/96w1r5zm898jgfvdkgvf95yw0sh1i8y9-ethtool-4.18
shrinking /nix/store/96w1r5zm898jgfvdkgvf95yw0sh1i8y9-ethtool-4.18/sbin/ethtool
gzipping man pages under /nix/store/96w1r5zm898jgfvdkgvf95yw0sh1i8y9-ethtool-4.18/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/96w1r5zm898jgfvdkgvf95yw0sh1i8y9-ethtool-4.18/sbin
patching script interpreter paths in /nix/store/96w1r5zm898jgfvdkgvf95yw0sh1i8y9-ethtool-4.18
checking for references to /build in /nix/store/96w1r5zm898jgfvdkgvf95yw0sh1i8y9-ethtool-4.18...
moving /nix/store/96w1r5zm898jgfvdkgvf95yw0sh1i8y9-ethtool-4.18/sbin/* to /nix/store/96w1r5zm898jgfvdkgvf95yw0sh1i8y9-ethtool-4.18/bin
/nix/store/96w1r5zm898jgfvdkgvf95yw0sh1i8y9-ethtool-4.18
```
