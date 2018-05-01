From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] GNUs on Darwin
Date: Tue, 01 May 2018 04:17:23 +0000
Message-ID: <39790.c385595459@nixpkgs.nixlore.dev>
In-Reply-To: <39790@nixpkgs.nixlore.dev>
References: <39790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39790#issuecomment-385595459
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39790&attempt_id=828efb61-8aa5-40cd-939a-be9e408420f2)

Attempted: dejagnu, dirmngr, inetutils, moe

Partial log (click to expand)
```
make[1]: Leaving directory '/private/tmp/nix-build-inetutils-1.9.4.drv-0/inetutils-1.9.4'
post-installation fixup
gzipping man pages under /nix/store/hnma00i8l99rylmq84wc7aj3cy4ab45s-inetutils-1.9.4/share/man/
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/hnma00i8l99rylmq84wc7aj3cy4ab45s-inetutils-1.9.4/libexec  /nix/store/hnma00i8l99rylmq84wc7aj3cy4ab45s-inetutils-1.9.4/bin
patching script interpreter paths in /nix/store/hnma00i8l99rylmq84wc7aj3cy4ab45s-inetutils-1.9.4
/nix/store/s0r6azg9kg2pm9xhmnlhawlsvmy6lmwx-dejagnu-1.6
/nix/store/fv01cbqm79s1zwn3d3x9d57qm0nfvrz9-dirmngr-1.1.1
/nix/store/hnma00i8l99rylmq84wc7aj3cy4ab45s-inetutils-1.9.4
/nix/store/pqla3gz8bq2rwaq7d27a3y8j2zxr9f1n-moe-1.9
```
