From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snapraid: 11.2 -> 11.3
Date: Thu, 08 Nov 2018 20:28:20 +0000
Message-ID: <49938.c437144290@nixpkgs.nixlore.dev>
In-Reply-To: <49938@nixpkgs.nixlore.dev>
References: <49938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49938#issuecomment-437144290
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49938&attempt_id=64857f02-5ac1-4648-a8d5-41676d9172fa)

Attempted: snapraid

Partial log (click to expand)
```
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/kxp6bsrdg464mgqjz69i82m7rx4n63mn-snapraid-11.3
shrinking /nix/store/kxp6bsrdg464mgqjz69i82m7rx4n63mn-snapraid-11.3/bin/snapraid
gzipping man pages under /nix/store/kxp6bsrdg464mgqjz69i82m7rx4n63mn-snapraid-11.3/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/kxp6bsrdg464mgqjz69i82m7rx4n63mn-snapraid-11.3/bin
patching script interpreter paths in /nix/store/kxp6bsrdg464mgqjz69i82m7rx4n63mn-snapraid-11.3
checking for references to /build in /nix/store/kxp6bsrdg464mgqjz69i82m7rx4n63mn-snapraid-11.3...
/nix/store/kxp6bsrdg464mgqjz69i82m7rx4n63mn-snapraid-11.3
```
