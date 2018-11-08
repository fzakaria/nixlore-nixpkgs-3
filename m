From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swaks: 20170101.0 -> 20181104.0
Date: Thu, 08 Nov 2018 20:20:52 +0000
Message-ID: <49936.c437142006@nixpkgs.nixlore.dev>
In-Reply-To: <49936@nixpkgs.nixlore.dev>
References: <49936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49936#issuecomment-437142006
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49936&attempt_id=edd05037-a79e-4080-ab9d-92b5e7b335a7)

Attempted: swaks

Partial log (click to expand)
```
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/xzqii9l6agkx82xnn4pwv3xj4g0xhrji-swaks-20181104.0
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xzqii9l6agkx82xnn4pwv3xj4g0xhrji-swaks-20181104.0/bin
patching script interpreter paths in /nix/store/xzqii9l6agkx82xnn4pwv3xj4g0xhrji-swaks-20181104.0
/nix/store/xzqii9l6agkx82xnn4pwv3xj4g0xhrji-swaks-20181104.0/bin/.swaks-wrapped: interpreter directive changed from "/usr/bin/perl" to "/nix/store/bzgcpj9fijmlxgjaa72fjys7m3ycijy8-perl-5.28.0/bin/perl"
checking for references to /build in /nix/store/xzqii9l6agkx82xnn4pwv3xj4g0xhrji-swaks-20181104.0...
/nix/store/xzqii9l6agkx82xnn4pwv3xj4g0xhrji-swaks-20181104.0
```
