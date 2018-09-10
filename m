From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] cloc: 1.76 -> 1.78
Date: Mon, 10 Sep 2018 19:52:56 +0000
Message-ID: <46494.c420038637@nixpkgs.nixlore.dev>
In-Reply-To: <46494@nixpkgs.nixlore.dev>
References: <46494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46494#issuecomment-420038637
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46494&attempt_id=5ec7911b-23fc-4268-bc2b-561b2c29cfd1)

Attempted: cloc

Partial log (click to expand)
```
install -m 644 *.1 /nix/store/mm7qm18if58577azgdxfb10v9sbh85ri-cloc-1.78/share/man/man1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/mm7qm18if58577azgdxfb10v9sbh85ri-cloc-1.78
gzipping man pages under /nix/store/mm7qm18if58577azgdxfb10v9sbh85ri-cloc-1.78/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/mm7qm18if58577azgdxfb10v9sbh85ri-cloc-1.78/bin
patching script interpreter paths in /nix/store/mm7qm18if58577azgdxfb10v9sbh85ri-cloc-1.78
/nix/store/mm7qm18if58577azgdxfb10v9sbh85ri-cloc-1.78/bin/cloc: interpreter directive changed from "/usr/local/perl/5.28.0/bin/perl" to "/nix/store/p3cg3qswdvq6vdjigs83did8km5dlqk7-perl-5.28.0/bin/perl"
checking for references to /build in /nix/store/mm7qm18if58577azgdxfb10v9sbh85ri-cloc-1.78...
/nix/store/mm7qm18if58577azgdxfb10v9sbh85ri-cloc-1.78
```
