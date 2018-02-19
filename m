From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] powertop: split man page into "man" output
Date: Mon, 19 Feb 2018 11:25:31 +0000
Message-ID: <35172.c366661625@nixpkgs.nixlore.dev>
In-Reply-To: <35172@nixpkgs.nixlore.dev>
References: <35172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35172#issuecomment-366661625
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35172&attempt_id=e4180013-5661-4b0c-bdc5-5b4b0f85f453)

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/y6xdx2462a1j2c48wjz98fzmyb6r5nj4-powertop-2.9/sbin
patching script interpreter paths in /nix/store/y6xdx2462a1j2c48wjz98fzmyb6r5nj4-powertop-2.9
checking for references to /build in /nix/store/y6xdx2462a1j2c48wjz98fzmyb6r5nj4-powertop-2.9...
moving /nix/store/y6xdx2462a1j2c48wjz98fzmyb6r5nj4-powertop-2.9/sbin/* to /nix/store/y6xdx2462a1j2c48wjz98fzmyb6r5nj4-powertop-2.9/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/3fkwr11sr93bb62f3x2a0i8hqqva59il-powertop-2.9-man
gzipping man pages under /nix/store/3fkwr11sr93bb62f3x2a0i8hqqva59il-powertop-2.9-man/share/man/
strip is /nix/store/adidfx4pa7vmvby0gjqqmiwg2x49yr27-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/3fkwr11sr93bb62f3x2a0i8hqqva59il-powertop-2.9-man
checking for references to /build in /nix/store/3fkwr11sr93bb62f3x2a0i8hqqva59il-powertop-2.9-man...
/nix/store/y6xdx2462a1j2c48wjz98fzmyb6r5nj4-powertop-2.9
```
