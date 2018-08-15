From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eclib: 20180710 -> 20180815
Date: Wed, 15 Aug 2018 23:24:38 +0000
Message-ID: <45067.c413370840@nixpkgs.nixlore.dev>
In-Reply-To: <45067@nixpkgs.nixlore.dev>
References: <45067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45067#issuecomment-413370840
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45067&attempt_id=4cc97da9-9e57-41b3-b8c2-46b2e49cddca)

Attempted: eclib

Partial log (click to expand)
```
make[2]: Nothing to be done for 'install-exec-am'.
make[2]: Nothing to be done for 'install-data-am'.
make[2]: Leaving directory '/private/tmp/nix-build-eclib-20180815.drv-0/source'
make[1]: Leaving directory '/private/tmp/nix-build-eclib-20180815.drv-0/source'
post-installation fixup
gzipping man pages under /nix/store/fydfy0jpkf3bnqh15mzx17rs5a3wc012-eclib-20180815/share/man/
strip is /nix/store/251fvx4mx9q4zarbca5cciasmn66p668-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/fydfy0jpkf3bnqh15mzx17rs5a3wc012-eclib-20180815/lib  /nix/store/fydfy0jpkf3bnqh15mzx17rs5a3wc012-eclib-20180815/bin
patching script interpreter paths in /nix/store/fydfy0jpkf3bnqh15mzx17rs5a3wc012-eclib-20180815
/nix/store/fydfy0jpkf3bnqh15mzx17rs5a3wc012-eclib-20180815
```
