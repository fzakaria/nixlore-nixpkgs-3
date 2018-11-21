From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bump: pythonPackages.simanneal, fastjet, herwig
Date: Wed, 21 Nov 2018 20:54:27 +0000
Message-ID: <49573.c440805401@nixpkgs.nixlore.dev>
In-Reply-To: <49573@nixpkgs.nixlore.dev>
References: <49573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49573#issuecomment-440805401
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49573&attempt_id=e57bb3a8-5369-4dcd-b91c-233ec99b8eac)

Attempted: python2Packages.simanneal, python3Packages.simanneal, fastjet, herwig

Partial log (click to expand)
```
make[1]: Leaving directory '/private/tmp/nix-build-herwig-7.1.4.drv-0/Herwig-7.1.4'
post-installation fixup
strip is /nix/store/rk3p99jbj4idl3dkkg1rxja5gz0qgs98-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/3i094ma6fd31qn5ab1l5qr2jgqg9ackc-herwig-7.1.4/lib  /nix/store/3i094ma6fd31qn5ab1l5qr2jgqg9ackc-herwig-7.1.4/bin
patching script interpreter paths in /nix/store/3i094ma6fd31qn5ab1l5qr2jgqg9ackc-herwig-7.1.4
/nix/store/3i094ma6fd31qn5ab1l5qr2jgqg9ackc-herwig-7.1.4/bin/herwig-config: interpreter directive changed from " /usr/bin/env bash" to "/nix/store/ixr5kls084hdlrs1wcy4c1q9fyw3rxfb-bash-4.4-p23/bin/bash"
/nix/store/53d2fhfmpcz9x2694k2m5pp4mhy3n85d-python2.7-simanneal-0.4.2
/nix/store/qhdm147lzg9aqqk7nlr6laa8b4jm1ygj-python3.7-simanneal-0.4.2
/nix/store/yb8chh51m9m4h0r2qnjswcd9kxb1h4hg-fastjet-3.3.2
/nix/store/3i094ma6fd31qn5ab1l5qr2jgqg9ackc-herwig-7.1.4
```
