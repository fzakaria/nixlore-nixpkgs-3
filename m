From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neofetch: 4.0.2 -> 5.0.0
Date: Sun, 24 Jun 2018 03:08:49 +0000
Message-ID: <42477.c399725326@nixpkgs.nixlore.dev>
In-Reply-To: <42477@nixpkgs.nixlore.dev>
References: <42477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42477#issuecomment-399725326
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42477&attempt_id=787e2801-7c69-4cbc-8d6b-eeb397a8a51f)

Attempted: neofetch

Partial log (click to expand)
```
install flags: PREFIX=\$\(out\) SYSCONFDIR=\$\(out\)/etc install
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/618xglpln812r9xdkbmrcch7y3n4dvx0-neofetch-5.0.0
gzipping man pages under /nix/store/618xglpln812r9xdkbmrcch7y3n4dvx0-neofetch-5.0.0/share/man/
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/618xglpln812r9xdkbmrcch7y3n4dvx0-neofetch-5.0.0/bin
patching script interpreter paths in /nix/store/618xglpln812r9xdkbmrcch7y3n4dvx0-neofetch-5.0.0
/nix/store/618xglpln812r9xdkbmrcch7y3n4dvx0-neofetch-5.0.0/bin/neofetch: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/618xglpln812r9xdkbmrcch7y3n4dvx0-neofetch-5.0.0...
/nix/store/618xglpln812r9xdkbmrcch7y3n4dvx0-neofetch-5.0.0
```
