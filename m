From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hisat2: init 2.1.0
Date: Thu, 16 Aug 2018 09:07:09 +0000
Message-ID: <45102.c413477709@nixpkgs.nixlore.dev>
In-Reply-To: <45102@nixpkgs.nixlore.dev>
References: <45102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45102#issuecomment-413477709
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45102&attempt_id=ff6309b6-d319-46bd-bcfb-0f095ab4d1a3)

Attempted: hisat2

Partial log (click to expand)
```
dirname: missing operand
Try 'dirname --help' for more information.
which: no gcc in (/nix/store/f6f3dhwjbi0mwcmd45g89094alxp40li-clang-wrapper-5.0.2/bin:/nix/store/7mkcfjzlzgycc6b7n5d3lmcal7v42vdy-clang-5.0.2/bin:/nix/store/ky1iq8hmr1b958d8fcaggpyaxhnfa8a6-coreutils-8.29/bin:/nix/store/9a574dabc03ywm48r42n5a2qd28gjl7p-cctools-binutils-darwin-wrapper/bin:/nix/store/251fvx4mx9q4zarbca5cciasmn66p668-cctools-binutils-darwin/bin:/nix/store/ky1iq8hmr1b958d8fcaggpyaxhnfa8a6-coreutils-8.29/bin:/nix/store/5h0lxbjam7z8kacazb3a25kbm11mxsrs-unzip-6.0/bin:/nix/store/95ifvh2cpawnfnjmp9ayr2f76vnskfl2-which-2.21/bin:/nix/store/lcb5fjx5qind424zfx8adrd3f1rn5xar-python-2.7.15/bin:/nix/store/ky1iq8hmr1b958d8fcaggpyaxhnfa8a6-coreutils-8.29/bin:/nix/store/9yc3xws4p54jyz5x5rf3cmmzyrlaqilj-findutils-4.6.0/bin:/nix/store/nh3adr5j6lvnxzwksiv064av80yqsryn-diffutils-3.6/bin:/nix/store/37k5czxj6c5zywrps0g8rqffbb7rhk0v-gnused-4.5/bin:/nix/store/4p1nydd81j03rxph6sjmvz0bq4qhmk1z-gnugrep-3.1/bin:/nix/store/23s49px17hh4qm89hysfgb0wrrkv2dpn-gawk-4.2.1/bin:/nix/store/5xncf6skingfyi78s112scm1mzj665v2-gnutar-1.30/bin:/nix/store/xx1qf80hv4x4hq21x29qfgml2qnahbbf-gzip-1.9/bin:/nix/store/zd53gw51jnlpz0f11hk8a7k68kjgs64c-bzip2-1.0.6.0.1-bin/bin:/nix/store/6jdrczbr2haw6yw10m5xg5mxksxbhfiy-gnumake-4.2.1/bin:/nix/store/hp9yq2m1i066irvasv20zr2lmj54fk9h-bash-4.4-p23/bin:/nix/store/q14z5idmqr6df1fjlad27nln0a1z8dmq-patch-2.7.6/bin:/nix/store/hza5gnygk6y4nwdvkzb009baax4c3xqs-xz-5.2.4-bin/bin)
dirname: missing operand
Try 'dirname --help' for more information.
/nix/store/hp9yq2m1i066irvasv20zr2lmj54fk9h-bash-4.4-p23/bin/bash: hostname: command not found
/nix/store/hp9yq2m1i066irvasv20zr2lmj54fk9h-bash-4.4-p23/bin/bash: /g++: No such file or directory
make: *** [Makefile:275: hisat2-build-s] Error 127
builder for '/nix/store/n7bjsb033dg9n31vqp3aanpwcx1gg7vr-hisat2-2.1.0.drv' failed with exit code 2
error: build of '/nix/store/n7bjsb033dg9n31vqp3aanpwcx1gg7vr-hisat2-2.1.0.drv' failed
```
