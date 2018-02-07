From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lsusb for OSX
Date: Wed, 07 Feb 2018 17:33:37 +0000
Message-ID: <34630.c363847240@nixpkgs.nixlore.dev>
In-Reply-To: <34630@nixpkgs.nixlore.dev>
References: <34630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34630#issuecomment-363847240
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34630&attempt_id=abe1ef60-db36-4338-a7bc-be0f544dbac3)

Partial log (click to expand)
```
building
no Makefile, doing nothing
installing
post-installation fixup
gzipping man pages under /nix/store/z5v2129ylhdpy7l5rrk1xpf40sp740ip-lsusb-1.0/share/man/
strip is /nix/store/5a88zk3jgimdmzg8rfhvm93kxib3njf9-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/z5v2129ylhdpy7l5rrk1xpf40sp740ip-lsusb-1.0/bin
patching script interpreter paths in /nix/store/z5v2129ylhdpy7l5rrk1xpf40sp740ip-lsusb-1.0
/nix/store/z5v2129ylhdpy7l5rrk1xpf40sp740ip-lsusb-1.0/bin/lsusb: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/s8mff1kmnc63b21ybdid2ni0fw7mzy7r-bash-4.4-p12/bin/bash"
/nix/store/z5v2129ylhdpy7l5rrk1xpf40sp740ip-lsusb-1.0
```
