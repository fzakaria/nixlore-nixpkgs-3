From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swaks: 20170101.0 -> 20181104.0
Date: Thu, 08 Nov 2018 20:20:40 +0000
Message-ID: <49936.c437141946@nixpkgs.nixlore.dev>
In-Reply-To: <49936@nixpkgs.nixlore.dev>
References: <49936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49936#issuecomment-437141946
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49936&attempt_id=346ab0c2-6cca-45c1-b515-69af5b4f7fd9)

Attempted: swaks

Partial log (click to expand)
```
no configure script, doing nothing
building
no Makefile, doing nothing
installing
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/da43f3q76pajs3g9ils3q23jnzg1d9zg-swaks-20181104.0/bin
patching script interpreter paths in /nix/store/da43f3q76pajs3g9ils3q23jnzg1d9zg-swaks-20181104.0
/nix/store/da43f3q76pajs3g9ils3q23jnzg1d9zg-swaks-20181104.0/bin/.swaks-wrapped: interpreter directive changed from "/usr/bin/perl" to "/nix/store/rnbicw8zk4273agv4vla8kqbxpyqf8n9-perl-5.28.0/bin/perl"
/nix/store/da43f3q76pajs3g9ils3q23jnzg1d9zg-swaks-20181104.0
```
