From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] packagekit: 1.1.9 -> 1.1.10
Date: Thu, 26 Apr 2018 19:06:10 +0000
Message-ID: <39532.c384756307@nixpkgs.nixlore.dev>
In-Reply-To: <39532@nixpkgs.nixlore.dev>
References: <39532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39532#issuecomment-384756307
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39532&attempt_id=c8d4c310-28b6-4518-bf4d-c82ac181ae8f)

Attempted: packagekit

Partial log (click to expand)
```
shrinking /nix/store/379ck6167z2p686lrzdh81am5rds7jm0-packagekit-1.1.10/libexec/packagekit-direct
shrinking /nix/store/379ck6167z2p686lrzdh81am5rds7jm0-packagekit-1.1.10/bin/pkcon
shrinking /nix/store/379ck6167z2p686lrzdh81am5rds7jm0-packagekit-1.1.10/bin/pkmon
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/379ck6167z2p686lrzdh81am5rds7jm0-packagekit-1.1.10/lib  /nix/store/379ck6167z2p686lrzdh81am5rds7jm0-packagekit-1.1.10/libexec  /nix/store/379ck6167z2p686lrzdh81am5rds7jm0-packagekit-1.1.10/bin
patching script interpreter paths in /nix/store/379ck6167z2p686lrzdh81am5rds7jm0-packagekit-1.1.10
/nix/store/379ck6167z2p686lrzdh81am5rds7jm0-packagekit-1.1.10/share/PackageKit/pk-upgrade-distro.sh: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/379ck6167z2p686lrzdh81am5rds7jm0-packagekit-1.1.10/share/PackageKit/helpers/test_spawn/search-name.sh: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/379ck6167z2p686lrzdh81am5rds7jm0-packagekit-1.1.10...
/nix/store/379ck6167z2p686lrzdh81am5rds7jm0-packagekit-1.1.10
```
