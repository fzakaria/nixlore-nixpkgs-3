From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.bignums: enable for Coq version 8.9
Date: Mon, 12 Nov 2018 11:50:29 +0000
Message-ID: <50264.c437852022@nixpkgs.nixlore.dev>
In-Reply-To: <50264@nixpkgs.nixlore.dev>
References: <50264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50264#issuecomment-437852022
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50264&attempt_id=a3ae1d0e-8f17-4e59-89ae-135a6c95df32)

Attempted: coqPackages_8_9.bignums

Partial log (click to expand)
```
make[2]: Leaving directory '/build/source'
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/svkgkxf8y1m25z1lyw669r31w095yvdj-coq8.9-bignums
shrinking /nix/store/svkgkxf8y1m25z1lyw669r31w095yvdj-coq8.9-bignums/lib/coq/8.9/user-contrib/Bignums/bignums_syntax_plugin.cmxs
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/svkgkxf8y1m25z1lyw669r31w095yvdj-coq8.9-bignums/lib
patching script interpreter paths in /nix/store/svkgkxf8y1m25z1lyw669r31w095yvdj-coq8.9-bignums
checking for references to /build in /nix/store/svkgkxf8y1m25z1lyw669r31w095yvdj-coq8.9-bignums...
/nix/store/svkgkxf8y1m25z1lyw669r31w095yvdj-coq8.9-bignums
```
