From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] sdcc, gputils: add gputils
Date: Tue, 17 Jul 2018 16:29:25 +0000
Message-ID: <43673.c405644734@nixpkgs.nixlore.dev>
In-Reply-To: <43673@nixpkgs.nixlore.dev>
References: <43673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43673#issuecomment-405644734
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43673&attempt_id=d98747d6-39f7-48c8-b072-8e453d93e9aa)

Attempted: gputils, sdcc

Partial log (click to expand)
```
shrinking /nix/store/6gjja4d6yyyg5mis0n2q48j2hmzvpv3q-gputils-1.5.0-1/bin/gplib
shrinking /nix/store/6gjja4d6yyyg5mis0n2q48j2hmzvpv3q-gputils-1.5.0-1/bin/gpvc
shrinking /nix/store/6gjja4d6yyyg5mis0n2q48j2hmzvpv3q-gputils-1.5.0-1/bin/gpstrip
gzipping man pages under /nix/store/6gjja4d6yyyg5mis0n2q48j2hmzvpv3q-gputils-1.5.0-1/share/man/
strip is /nix/store/90vmpr41dzsx350k5argycaf693hnl1l-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/6gjja4d6yyyg5mis0n2q48j2hmzvpv3q-gputils-1.5.0-1/bin 
patching script interpreter paths in /nix/store/6gjja4d6yyyg5mis0n2q48j2hmzvpv3q-gputils-1.5.0-1
checking for references to /tmp/nix-build-gputils-1.5.0-1.drv-0 in /nix/store/6gjja4d6yyyg5mis0n2q48j2hmzvpv3q-gputils-1.5.0-1...
/nix/store/6gjja4d6yyyg5mis0n2q48j2hmzvpv3q-gputils-1.5.0-1
/nix/store/7qnwxb7f8k7j7l8sc197xrv2ng9s7swa-sdcc-3.7.0
```
