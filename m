From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jackett: 0.10.446 -> 0.10.471
Date: Thu, 29 Nov 2018 21:57:39 +0000
Message-ID: <51168.c443008631@nixpkgs.nixlore.dev>
In-Reply-To: <51168@nixpkgs.nixlore.dev>
References: <51168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51168#issuecomment-443008631
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51168&attempt_id=9a9ec2cd-6121-4a6a-8512-76705037e45c)

Attempted: jackett

Partial log (click to expand)
```
no configure script, doing nothing
building
no Makefile, doing nothing
installing
post-installation fixup
strip is /nix/store/mvpvjar6m4jpjcz48715w2pax53djv6g-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/vq74z9vgv1arkyaqnbad45c9ig9zyjx4-jackett-0.10.471/bin
patching script interpreter paths in /nix/store/vq74z9vgv1arkyaqnbad45c9ig9zyjx4-jackett-0.10.471
/nix/store/vq74z9vgv1arkyaqnbad45c9ig9zyjx4-jackett-0.10.471/share/jackett-0.10.471/install_service_macos: interpreter directive changed from "/bin/bash" to "/nix/store/sv35yjk452mggg76bz94nppibj96a66h-bash-4.4-p23/bin/bash"
/nix/store/vq74z9vgv1arkyaqnbad45c9ig9zyjx4-jackett-0.10.471
```
