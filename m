From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jdupes: 1.10.2 -> 1.10.4
Date: Fri, 21 Sep 2018 19:10:37 +0000
Message-ID: <47040.c423642210@nixpkgs.nixlore.dev>
In-Reply-To: <47040@nixpkgs.nixlore.dev>
References: <47040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47040#issuecomment-423642210
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47040&attempt_id=ea81656f-16f0-45d3-af82-89c742e254eb)

Attempted: jdupes

Partial log (click to expand)
```
install  -m 0644                jdupes.1 /nix/store/h2h6d7zx5ik1505gf84jv98ak815d7bw-jdupes-1.10.4/share/man/man1/jdupes.1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/h2h6d7zx5ik1505gf84jv98ak815d7bw-jdupes-1.10.4
shrinking /nix/store/h2h6d7zx5ik1505gf84jv98ak815d7bw-jdupes-1.10.4/bin/jdupes
gzipping man pages under /nix/store/h2h6d7zx5ik1505gf84jv98ak815d7bw-jdupes-1.10.4/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/h2h6d7zx5ik1505gf84jv98ak815d7bw-jdupes-1.10.4/bin
patching script interpreter paths in /nix/store/h2h6d7zx5ik1505gf84jv98ak815d7bw-jdupes-1.10.4
checking for references to /build in /nix/store/h2h6d7zx5ik1505gf84jv98ak815d7bw-jdupes-1.10.4...
/nix/store/h2h6d7zx5ik1505gf84jv98ak815d7bw-jdupes-1.10.4
```
