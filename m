From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] altcoins.btc1: 1.14.5 -> 1.15.1
Date: Sat, 10 Mar 2018 01:00:54 +0000
Message-ID: <36712.c371987746@nixpkgs.nixlore.dev>
In-Reply-To: <36712@nixpkgs.nixlore.dev>
References: <36712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36712#issuecomment-371987746
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36712&attempt_id=85e302c4-f6e3-4fe2-8b0e-1ade19041366)

Partial log (click to expand)
```
checking for lrelease-qt4... no
checking for lrelease4... no
checking for lrelease... /nix/store/r5m4r6mjcdp1s26vlwmgw73kdwjj1xf2-qt-4.8.7/bin/lrelease
checking for lupdate-qt4... no
checking for lupdate4... no
checking for lupdate... /nix/store/r5m4r6mjcdp1s26vlwmgw73kdwjj1xf2-qt-4.8.7/bin/lupdate
checking whether the linker accepts -framework Foundation -framework ApplicationServices -framework AppKit... no
configure: error: could not find base frameworks
builder for '/nix/store/l2hhsj67qwxfls5sag5783ddabd0m16h-bit1-1.15.1.drv' failed with exit code 1
error: build of '/nix/store/l2hhsj67qwxfls5sag5783ddabd0m16h-bit1-1.15.1.drv' failed
```
