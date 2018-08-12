From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dcraw: fix build on Darwin
Date: Sun, 12 Aug 2018 10:27:25 +0000
Message-ID: <44912.c412333338@nixpkgs.nixlore.dev>
In-Reply-To: <44912@nixpkgs.nixlore.dev>
References: <44912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44912#issuecomment-412333338
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44912&attempt_id=d174ae4b-22d8-4cc4-a43a-389ed77454c8)

Attempted: dcraw

Partial log (click to expand)
```
ld: warning: option -s is obsolete and being ignored
installing
install flags: install
make: Nothing to be done for 'install'.
post-installation fixup
gzipping man pages under /nix/store/m04hllh7rh6hvmxisj9fv2zj3jyzmcx1-dcraw-9.28.0/share/man/
strip is /nix/store/251fvx4mx9q4zarbca5cciasmn66p668-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/m04hllh7rh6hvmxisj9fv2zj3jyzmcx1-dcraw-9.28.0/bin
patching script interpreter paths in /nix/store/m04hllh7rh6hvmxisj9fv2zj3jyzmcx1-dcraw-9.28.0
/nix/store/m04hllh7rh6hvmxisj9fv2zj3jyzmcx1-dcraw-9.28.0
```
