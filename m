From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pmd: 6.1.0 -> 6.2.0
Date: Sat, 31 Mar 2018 03:32:42 +0000
Message-ID: <38164.c377662594@nixpkgs.nixlore.dev>
In-Reply-To: <38164@nixpkgs.nixlore.dev>
References: <38164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38164#issuecomment-377662594
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38164&attempt_id=7cd2ed48-3811-4afc-9a1a-960847f2de28)

Attempted: pmd

Partial log (click to expand)
```
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/5fz8m37dhw37sj84b0pypazlhafr3j8a-pmd-6.2.0
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/5fz8m37dhw37sj84b0pypazlhafr3j8a-pmd-6.2.0/lib  /nix/store/5fz8m37dhw37sj84b0pypazlhafr3j8a-pmd-6.2.0/bin
patching script interpreter paths in /nix/store/5fz8m37dhw37sj84b0pypazlhafr3j8a-pmd-6.2.0
/nix/store/5fz8m37dhw37sj84b0pypazlhafr3j8a-pmd-6.2.0/bin/run.sh: interpreter directive changed from "/bin/bash" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/5fz8m37dhw37sj84b0pypazlhafr3j8a-pmd-6.2.0...
/nix/store/5fz8m37dhw37sj84b0pypazlhafr3j8a-pmd-6.2.0
```
