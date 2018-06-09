From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aria2: 1.33.1 -> 1.34.0
Date: Sat, 09 Jun 2018 07:24:36 +0000
Message-ID: <41739.c395947393@nixpkgs.nixlore.dev>
In-Reply-To: <41739@nixpkgs.nixlore.dev>
References: <41739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41739#issuecomment-395947393
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41739&attempt_id=f6c1b653-2fce-4868-85bd-fb18d4f38576)

Attempted: aria2

Partial log (click to expand)
```
make[2]: Leaving directory '/build/source'
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/fg8dckvl4s8b7x99r6ar3jb20i45gqdh-aria2-1.34.0
shrinking /nix/store/fg8dckvl4s8b7x99r6ar3jb20i45gqdh-aria2-1.34.0/bin/aria2c
gzipping man pages under /nix/store/fg8dckvl4s8b7x99r6ar3jb20i45gqdh-aria2-1.34.0/share/man/
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/fg8dckvl4s8b7x99r6ar3jb20i45gqdh-aria2-1.34.0/bin
patching script interpreter paths in /nix/store/fg8dckvl4s8b7x99r6ar3jb20i45gqdh-aria2-1.34.0
checking for references to /build in /nix/store/fg8dckvl4s8b7x99r6ar3jb20i45gqdh-aria2-1.34.0...
```
