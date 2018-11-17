From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Repology fixes
Date: Sat, 17 Nov 2018 23:08:49 +0000
Message-ID: <50528.c439654341@nixpkgs.nixlore.dev>
In-Reply-To: <50528@nixpkgs.nixlore.dev>
References: <50528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50528#issuecomment-439654341
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50528&attempt_id=6d130f44-1af5-4f70-a74f-c66c9e25fd77)

Attempted: feedreader, fwts, librepo, libskk, libsolv, ostree

Partial log (click to expand)
```
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/zznj8p8vnviwf4xlcldxhdplic7lsp26-fwts-18.11.00/lib  /nix/store/zznj8p8vnviwf4xlcldxhdplic7lsp26-fwts-18.11.00/bin
patching script interpreter paths in /nix/store/zznj8p8vnviwf4xlcldxhdplic7lsp26-fwts-18.11.00
checking for references to /build in /nix/store/zznj8p8vnviwf4xlcldxhdplic7lsp26-fwts-18.11.00...
/nix/store/y9dbg4m05mid9gihpsp6709zvpbd4wjq-FeedReader-2.4.1
/nix/store/zznj8p8vnviwf4xlcldxhdplic7lsp26-fwts-18.11.00
/nix/store/kmv708z5davm0w6qqbgqxlpm8h1ziazz-librepo-1.9.2
/nix/store/w4dni1h2j6qwa87yyxy00kgkxblzhb8p-libskk-1.0.5
/nix/store/libw6nrmzjzjvhsqqynlxc5rzfax8lfy-libsolv-0.7.1
/nix/store/qr6ni3k5sjr7d6hni2qzyh0b4pq0j0dc-ostree-2018.9
```
