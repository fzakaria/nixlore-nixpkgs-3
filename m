From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mysqltuner: 1.6.18 -> 1.7.13
Date: Mon, 19 Nov 2018 08:43:13 +0000
Message-ID: <50689.c439813224@nixpkgs.nixlore.dev>
In-Reply-To: <50689@nixpkgs.nixlore.dev>
References: <50689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50689#issuecomment-439813224
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50689&attempt_id=3015e88e-f43f-44c6-b494-3c8673006858)

Attempted: mysqltuner

Partial log (click to expand)
```
no configure script, doing nothing
building
no Makefile, doing nothing
installing
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/vbxx46r4dsnc61fmf4l3lh6vbdzv8j6f-mysqltuner-1.7.13/bin
patching script interpreter paths in /nix/store/vbxx46r4dsnc61fmf4l3lh6vbdzv8j6f-mysqltuner-1.7.13
/nix/store/vbxx46r4dsnc61fmf4l3lh6vbdzv8j6f-mysqltuner-1.7.13/bin/mysqltuner: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/rnbicw8zk4273agv4vla8kqbxpyqf8n9-perl-5.28.0/bin/perl"
/nix/store/vbxx46r4dsnc61fmf4l3lh6vbdzv8j6f-mysqltuner-1.7.13
```
