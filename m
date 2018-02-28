From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pastebinit: 1.4.1 -> 1.5
Date: Wed, 28 Feb 2018 02:55:13 +0000
Message-ID: <35953.c369104419@nixpkgs.nixlore.dev>
In-Reply-To: <35953@nixpkgs.nixlore.dev>
References: <35953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35953#issuecomment-369104419
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35953&attempt_id=3298da0b-76b6-447a-8ac0-9c5361743104)

Partial log (click to expand)
```
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/5jkp246zcc0k7lbrkngsr005brnf3giy-pastebinit-1.5
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/5jkp246zcc0k7lbrkngsr005brnf3giy-pastebinit-1.5/bin 
patching script interpreter paths in /nix/store/5jkp246zcc0k7lbrkngsr005brnf3giy-pastebinit-1.5
/nix/store/5jkp246zcc0k7lbrkngsr005brnf3giy-pastebinit-1.5/bin/pastebinit: interpreter directive changed from "/usr/bin/python3" to "/nix/store/p1bp0kpmxi7nzrla7n7c4waqic0a2myk-python3-3.6.4/bin/python3"
checking for references to /tmp/nix-build-pastebinit-1.5.drv-0 in /nix/store/5jkp246zcc0k7lbrkngsr005brnf3giy-pastebinit-1.5...
/nix/store/5jkp246zcc0k7lbrkngsr005brnf3giy-pastebinit-1.5
```
