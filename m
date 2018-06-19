From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-pin: 0.3.1 -> 0.3.4
Date: Tue, 19 Jun 2018 11:14:15 +0000
Message-ID: <42219.c398363020@nixpkgs.nixlore.dev>
In-Reply-To: <42219@nixpkgs.nixlore.dev>
References: <42219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42219#issuecomment-398363020
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42219&attempt_id=61469257-9ec9-4755-9311-d95329c4acee)

Attempted: nix-pin

Partial log (click to expand)
```
no configure script, doing nothing
building
no Makefile, doing nothing
installing
post-installation fixup
strip is /nix/store/8q05v40n0f7amgw70pk6bkb23r7hrzgn-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/yl0wjxw8sdc1hh25ywbczpsayxyfr614-nix-pin-0.3.4/bin
patching script interpreter paths in /nix/store/yl0wjxw8sdc1hh25ywbczpsayxyfr614-nix-pin-0.3.4
/nix/store/yl0wjxw8sdc1hh25ywbczpsayxyfr614-nix-pin-0.3.4/bin/.nix-pin-wrapped: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/2kjsky9h9h9klwb08f7h4vfkji3ii6ax-python3-3.6.5/bin/python3"
/nix/store/yl0wjxw8sdc1hh25ywbczpsayxyfr614-nix-pin-0.3.4
```
