From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-pin: init at 0.1.2
Date: Mon, 09 Apr 2018 08:02:11 +0000
Message-ID: <38374.c379668243@nixpkgs.nixlore.dev>
In-Reply-To: <38374@nixpkgs.nixlore.dev>
References: <38374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38374#issuecomment-379668243
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38374&attempt_id=d890a28a-e00d-4db7-aa95-d786f524bff6)

Attempted: nix-pin

Partial log (click to expand)
```
configuring
no configure script, doing nothing
building
installing
post-installation fixup
strip is /nix/store/0fzpxnsanc02i4jsb1yhchjp4p62b2n3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/bkzlhda2w6kp5ab7ffppilxpv8dj89k2-nix-pin-0.1.2/bin
patching script interpreter paths in /nix/store/bkzlhda2w6kp5ab7ffppilxpv8dj89k2-nix-pin-0.1.2
/nix/store/bkzlhda2w6kp5ab7ffppilxpv8dj89k2-nix-pin-0.1.2/bin/nix-pin: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/mxrl6zan6h63cwl62bd91bgaghz2d94y-python3-3.6.4/bin/python3"
/nix/store/bkzlhda2w6kp5ab7ffppilxpv8dj89k2-nix-pin-0.1.2
```
