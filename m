From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cbatticon: 1.6.7 -> 1.6.8
Date: Wed, 11 Apr 2018 10:03:32 +0000
Message-ID: <38747.c380398447@nixpkgs.nixlore.dev>
In-Reply-To: <38747@nixpkgs.nixlore.dev>
References: <38747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38747#issuecomment-380398447
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38747&attempt_id=6008495d-2228-4755-931f-f11bc4c112df)

Attempted: cbatticon

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/kz8gj0xczwhs8cng1x8jrxgr6qjhssh1-cbatticon-1.6.8
shrinking /nix/store/kz8gj0xczwhs8cng1x8jrxgr6qjhssh1-cbatticon-1.6.8/bin/cbatticon
gzipping man pages under /nix/store/kz8gj0xczwhs8cng1x8jrxgr6qjhssh1-cbatticon-1.6.8/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/kz8gj0xczwhs8cng1x8jrxgr6qjhssh1-cbatticon-1.6.8/bin
patching script interpreter paths in /nix/store/kz8gj0xczwhs8cng1x8jrxgr6qjhssh1-cbatticon-1.6.8
checking for references to /build in /nix/store/kz8gj0xczwhs8cng1x8jrxgr6qjhssh1-cbatticon-1.6.8...
/nix/store/kz8gj0xczwhs8cng1x8jrxgr6qjhssh1-cbatticon-1.6.8
```
