From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spectre-meltdown-checker: 0.31 -> 0.32
Date: Sun, 21 Jan 2018 22:44:28 +0000
Message-ID: <34106.r90347656@nixpkgs.nixlore.dev>
In-Reply-To: <34106@nixpkgs.nixlore.dev>
References: <34106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34106#pullrequestreview-90347656
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success for system: aarch64-linux

```
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/7ajj8hhiyah02zlld82lnp40h65pfch0-spectre-meltdown-checker-0.32
strip is /nix/store/jwz859pxqj7sl2dbwvmxkx68jp774izb-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/7ajj8hhiyah02zlld82lnp40h65pfch0-spectre-meltdown-checker-0.32/lib  /nix/store/7ajj8hhiyah02zlld82lnp40h65pfch0-spectre-meltdown-checker-0.32/bin
patching script interpreter paths in /nix/store/7ajj8hhiyah02zlld82lnp40h65pfch0-spectre-meltdown-checker-0.32
/nix/store/7ajj8hhiyah02zlld82lnp40h65pfch0-spectre-meltdown-checker-0.32/lib/spectre-meltdown-checker.sh: interpreter directive changed from " /bin/sh" to "/nix/store/rc78viijga8i0m4imrnqk8d1csyqr8yx-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/7ajj8hhiyah02zlld82lnp40h65pfch0-spectre-meltdown-checker-0.32...
/nix/store/7ajj8hhiyah02zlld82lnp40h65pfch0-spectre-meltdown-checker-0.32
```
