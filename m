From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-pin: 0.3.4 -> 0.4.0
Date: Thu, 20 Sep 2018 17:39:26 +0000
Message-ID: <46955.c423270864@nixpkgs.nixlore.dev>
In-Reply-To: <46955@nixpkgs.nixlore.dev>
References: <46955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46955#issuecomment-423270864
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46955&attempt_id=3d2caff9-0499-4f1b-9464-c9c0152362fb)

Attempted: nix-pin

Partial log (click to expand)
```
no configure script, doing nothing
building
no Makefile, doing nothing
installing
post-installation fixup
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/gwgd2pmpc6ahzarjhq1rzd0pvycjldy3-nix-pin-0.4.0/bin
patching script interpreter paths in /nix/store/gwgd2pmpc6ahzarjhq1rzd0pvycjldy3-nix-pin-0.4.0
/nix/store/gwgd2pmpc6ahzarjhq1rzd0pvycjldy3-nix-pin-0.4.0/bin/.nix-pin-wrapped: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/dlswl7xjvh3bsfydygqzi2n0f82p5d9p-python3-3.6.6/bin/python3"
/nix/store/gwgd2pmpc6ahzarjhq1rzd0pvycjldy3-nix-pin-0.4.0
```
