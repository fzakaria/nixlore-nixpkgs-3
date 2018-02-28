From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] srelay: 0.4.8b6 -> 0.4.8
Date: Wed, 28 Feb 2018 04:22:18 +0000
Message-ID: <36033.c369117114@nixpkgs.nixlore.dev>
In-Reply-To: <36033@nixpkgs.nixlore.dev>
References: <36033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36033#issuecomment-369117114
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36033&attempt_id=e85f2b5f-f6d6-493b-b3e5-13cc108df734)

Partial log (click to expand)
```
clang -I.  -DHAVE_CONFIG_H -DSYSCONFDIR=\"/nix/store/pdh2nywhllslg6ymb2cgdx1h7njm8jk1-srelay-0.4.8/etc\" -O2 -Wall -c main.c
clang -I.  -DHAVE_CONFIG_H -DSYSCONFDIR=\"/nix/store/pdh2nywhllslg6ymb2cgdx1h7njm8jk1-srelay-0.4.8/etc\" -O2 -Wall -c auth-pwd.c
clang -I.  -DHAVE_CONFIG_H -DSYSCONFDIR=\"/nix/store/pdh2nywhllslg6ymb2cgdx1h7njm8jk1-srelay-0.4.8/etc\" -O2 -Wall -c get-bind.c
clang init.o readconf.o util.o socks.o relay.o main.o auth-pwd.o get-bind.o   -o srelay
installing
post-installation fixup
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/pdh2nywhllslg6ymb2cgdx1h7njm8jk1-srelay-0.4.8/bin
patching script interpreter paths in /nix/store/pdh2nywhllslg6ymb2cgdx1h7njm8jk1-srelay-0.4.8
/nix/store/pdh2nywhllslg6ymb2cgdx1h7njm8jk1-srelay-0.4.8
```
