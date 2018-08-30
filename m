From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nfs-utils: 2.1.1 -> 2.3.2, integrate libnfsidmap
Date: Thu, 30 Aug 2018 18:19:18 +0000
Message-ID: <45748.c417418304@nixpkgs.nixlore.dev>
In-Reply-To: <45748@nixpkgs.nixlore.dev>
References: <45748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45748#issuecomment-417418304
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45748&attempt_id=37ffa5c8-551c-4d4c-b0b3-73c30c0d61f6)

Attempted: nfs-utils

Partial log (click to expand)
```
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/3mmplscc52cw242inxsmzl64msk2814s-nfs-utils-2.3.2-lib/lib
patching script interpreter paths in /nix/store/3mmplscc52cw242inxsmzl64msk2814s-nfs-utils-2.3.2-lib
checking for references to /build in /nix/store/3mmplscc52cw242inxsmzl64msk2814s-nfs-utils-2.3.2-lib...
shrinking RPATHs of ELF executables and libraries in /nix/store/q4yg2xc75fgp814c2njw40n0hagj7vzv-nfs-utils-2.3.2-man
gzipping man pages under /nix/store/q4yg2xc75fgp814c2njw40n0hagj7vzv-nfs-utils-2.3.2-man/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/q4yg2xc75fgp814c2njw40n0hagj7vzv-nfs-utils-2.3.2-man
checking for references to /build in /nix/store/q4yg2xc75fgp814c2njw40n0hagj7vzv-nfs-utils-2.3.2-man...
/nix/store/q7da3d778prijkns7yzmdrjlf5np8ar6-nfs-utils-2.3.2
```
