From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spectre-meltdown-checker: 0.33 -> 0.34
Date: Thu, 01 Feb 2018 01:17:57 +0000
Message-ID: <34478.c362126339@nixpkgs.nixlore.dev>
In-Reply-To: <34478@nixpkgs.nixlore.dev>
References: <34478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34478#issuecomment-362126339
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34478&attempt_id=none)

Partial log (click to expand)
```
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/fra2pbjnwj4d7x0rjid9893b85mqk1ip-spectre-meltdown-checker-0.34
strip is /nix/store/jwz859pxqj7sl2dbwvmxkx68jp774izb-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/fra2pbjnwj4d7x0rjid9893b85mqk1ip-spectre-meltdown-checker-0.34/lib  /nix/store/fra2pbjnwj4d7x0rjid9893b85mqk1ip-spectre-meltdown-checker-0.34/bin
patching script interpreter paths in /nix/store/fra2pbjnwj4d7x0rjid9893b85mqk1ip-spectre-meltdown-checker-0.34
/nix/store/fra2pbjnwj4d7x0rjid9893b85mqk1ip-spectre-meltdown-checker-0.34/lib/spectre-meltdown-checker.sh: interpreter directive changed from " /bin/sh" to "/nix/store/rc78viijga8i0m4imrnqk8d1csyqr8yx-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/fra2pbjnwj4d7x0rjid9893b85mqk1ip-spectre-meltdown-checker-0.34...
/nix/store/fra2pbjnwj4d7x0rjid9893b85mqk1ip-spectre-meltdown-checker-0.34
```
