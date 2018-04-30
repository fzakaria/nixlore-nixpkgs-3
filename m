From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud: 13.0.1 -> 13.0.2
Date: Mon, 30 Apr 2018 20:01:15 +0000
Message-ID: <39746.c385511689@nixpkgs.nixlore.dev>
In-Reply-To: <39746@nixpkgs.nixlore.dev>
References: <39746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39746#issuecomment-385511689
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39746&attempt_id=b4f24731-0873-4c2e-80f0-047000885cc6)

Attempted: nextcloud

Partial log (click to expand)
```
configuring
no configure script, doing nothing
building
no Makefile, doing nothing
installing
post-installation fixup
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/ryz48xqrj21z3cqzzah0vcrffxh3ja3d-nextcloud-13.0.2/lib
patching script interpreter paths in /nix/store/ryz48xqrj21z3cqzzah0vcrffxh3ja3d-nextcloud-13.0.2
/nix/store/ryz48xqrj21z3cqzzah0vcrffxh3ja3d-nextcloud-13.0.2
```
