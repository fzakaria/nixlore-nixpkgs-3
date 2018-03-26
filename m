From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netcat-openbsd: fix w/musl by providing b64_ntop
Date: Mon, 26 Mar 2018 17:55:46 +0000
Message-ID: <37819.c376255408@nixpkgs.nixlore.dev>
In-Reply-To: <37819@nixpkgs.nixlore.dev>
References: <37819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37819#issuecomment-376255408
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37819&attempt_id=7ed76e86-29d3-4046-b47d-ab2f6f5000ef)

Attempted: netcat-openbsd

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/i890bpp846jffnnwq83yi949azahgnag-netcat-openbsd-1.187
shrinking /nix/store/i890bpp846jffnnwq83yi949azahgnag-netcat-openbsd-1.187/bin/nc
gzipping man pages under /nix/store/i890bpp846jffnnwq83yi949azahgnag-netcat-openbsd-1.187/share/man/
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/i890bpp846jffnnwq83yi949azahgnag-netcat-openbsd-1.187/bin
patching script interpreter paths in /nix/store/i890bpp846jffnnwq83yi949azahgnag-netcat-openbsd-1.187
checking for references to /build in /nix/store/i890bpp846jffnnwq83yi949azahgnag-netcat-openbsd-1.187...
/nix/store/i890bpp846jffnnwq83yi949azahgnag-netcat-openbsd-1.187
```
