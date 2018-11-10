From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hdparm: 9.56 -> 9.58
Date: Sat, 10 Nov 2018 01:10:49 +0000
Message-ID: <50098.c437543331@nixpkgs.nixlore.dev>
In-Reply-To: <50098@nixpkgs.nixlore.dev>
References: <50098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50098#issuecomment-437543331
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50098&attempt_id=f96fe8dc-ef30-4b88-8c67-2cd81f08e3bf)

Attempted: hdparm

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/1z96mqz3awqlnpr8fgyx89ixz0rb1sjs-hdparm-9.58
shrinking /nix/store/1z96mqz3awqlnpr8fgyx89ixz0rb1sjs-hdparm-9.58/sbin/hdparm
gzipping man pages under /nix/store/1z96mqz3awqlnpr8fgyx89ixz0rb1sjs-hdparm-9.58/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/1z96mqz3awqlnpr8fgyx89ixz0rb1sjs-hdparm-9.58/sbin
patching script interpreter paths in /nix/store/1z96mqz3awqlnpr8fgyx89ixz0rb1sjs-hdparm-9.58
checking for references to /build in /nix/store/1z96mqz3awqlnpr8fgyx89ixz0rb1sjs-hdparm-9.58...
moving /nix/store/1z96mqz3awqlnpr8fgyx89ixz0rb1sjs-hdparm-9.58/sbin/* to /nix/store/1z96mqz3awqlnpr8fgyx89ixz0rb1sjs-hdparm-9.58/bin
/nix/store/1z96mqz3awqlnpr8fgyx89ixz0rb1sjs-hdparm-9.58
```
