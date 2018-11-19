From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mwic: 0.7.6 -> 0.7.7
Date: Mon, 19 Nov 2018 09:27:09 +0000
Message-ID: <50692.c439826153@nixpkgs.nixlore.dev>
In-Reply-To: <50692@nixpkgs.nixlore.dev>
References: <50692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50692#issuecomment-439826153
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50692&attempt_id=0cb9c5e8-f91e-4b79-bb16-3470b2c7157e)

Attempted: mwic

Partial log (click to expand)
```
install -p -D -m644 doc/mwic.1 /nix/store/l01aqwk8cbccv4kgmwv8fslfx0gg2rcv-mwic-0.7.7/share/man/man1/mwic.1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/l01aqwk8cbccv4kgmwv8fslfx0gg2rcv-mwic-0.7.7
gzipping man pages under /nix/store/l01aqwk8cbccv4kgmwv8fslfx0gg2rcv-mwic-0.7.7/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/l01aqwk8cbccv4kgmwv8fslfx0gg2rcv-mwic-0.7.7/bin
patching script interpreter paths in /nix/store/l01aqwk8cbccv4kgmwv8fslfx0gg2rcv-mwic-0.7.7
/nix/store/l01aqwk8cbccv4kgmwv8fslfx0gg2rcv-mwic-0.7.7/bin/mwic: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/16wqq9ihrkdim3x8xs1lkxa3f4l3p3ir-python3-3.6.6/bin/python3"
checking for references to /build in /nix/store/l01aqwk8cbccv4kgmwv8fslfx0gg2rcv-mwic-0.7.7...
/nix/store/l01aqwk8cbccv4kgmwv8fslfx0gg2rcv-mwic-0.7.7
```
