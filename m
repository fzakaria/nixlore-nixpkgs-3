From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jackett: 0.10.420 -> 0.10.434
Date: Tue, 13 Nov 2018 17:22:08 +0000
Message-ID: <50306.c438357701@nixpkgs.nixlore.dev>
In-Reply-To: <50306@nixpkgs.nixlore.dev>
References: <50306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50306#issuecomment-438357701
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50306&attempt_id=76415aab-3cc6-4036-9eb9-791d555ab971)

Attempted: jackett

Partial log (click to expand)
```
no configure script, doing nothing
building
no Makefile, doing nothing
installing
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/1iyxm4ml9hn6ly16hvr8v2wx4bgafpl1-jackett-0.10.434/bin
patching script interpreter paths in /nix/store/1iyxm4ml9hn6ly16hvr8v2wx4bgafpl1-jackett-0.10.434
/nix/store/1iyxm4ml9hn6ly16hvr8v2wx4bgafpl1-jackett-0.10.434/share/jackett-0.10.434/install_service_macos: interpreter directive changed from "/bin/bash" to "/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/bash"
/nix/store/1iyxm4ml9hn6ly16hvr8v2wx4bgafpl1-jackett-0.10.434
```
