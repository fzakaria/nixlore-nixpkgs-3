From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hivex: 1.3.14 -> 1.3.15
Date: Fri, 09 Mar 2018 02:45:07 +0000
Message-ID: <36594.c371695924@nixpkgs.nixlore.dev>
In-Reply-To: <36594@nixpkgs.nixlore.dev>
References: <36594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36594#issuecomment-371695924
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36594&attempt_id=911a146f-7223-4885-b78b-c7b814db2248)

Partial log (click to expand)
```
shrinking /nix/store/51i8hsky98adqqvgzv7ij45gr7yiw8ri-hivex-1.3.15/lib/perl5/site_perl/5.24.3/aarch64-linux-thread-multi/auto/Win/Hivex/Hivex.so
shrinking /nix/store/51i8hsky98adqqvgzv7ij45gr7yiw8ri-hivex-1.3.15/lib/libhivex.so.0.0.0
gzipping man pages under /nix/store/51i8hsky98adqqvgzv7ij45gr7yiw8ri-hivex-1.3.15/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/51i8hsky98adqqvgzv7ij45gr7yiw8ri-hivex-1.3.15/lib  /nix/store/51i8hsky98adqqvgzv7ij45gr7yiw8ri-hivex-1.3.15/bin
patching script interpreter paths in /nix/store/51i8hsky98adqqvgzv7ij45gr7yiw8ri-hivex-1.3.15
/nix/store/51i8hsky98adqqvgzv7ij45gr7yiw8ri-hivex-1.3.15/bin/.hivexregedit-wrapped: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/g1naqig0jxakwmf8688d95xfm8xch4dm-perl-5.24.3/bin/perl"
/nix/store/51i8hsky98adqqvgzv7ij45gr7yiw8ri-hivex-1.3.15/bin/.hivexget-wrapped: interpreter directive changed from "/bin/bash -" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash -"
checking for references to /build in /nix/store/51i8hsky98adqqvgzv7ij45gr7yiw8ri-hivex-1.3.15...
/nix/store/51i8hsky98adqqvgzv7ij45gr7yiw8ri-hivex-1.3.15
```
