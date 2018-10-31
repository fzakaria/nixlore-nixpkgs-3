From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] albert: 0.14.21 -> 0.14.22
Date: Wed, 31 Oct 2018 00:28:30 +0000
Message-ID: <49500.c434518903@nixpkgs.nixlore.dev>
In-Reply-To: <49500@nixpkgs.nixlore.dev>
References: <49500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49500#issuecomment-434518903
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49500&attempt_id=538bd327-748e-417a-822f-e482905b4339)

Attempted: albert

Partial log (click to expand)
```
shrinking /nix/store/wlkazryv4d4jlk2g15c2k2l0y9s72sxd-albert-0.14.22/libs/albert/libxdg.so
shrinking /nix/store/wlkazryv4d4jlk2g15c2k2l0y9s72sxd-albert-0.14.22/libs/albert/libalbertcore.so
shrinking /nix/store/wlkazryv4d4jlk2g15c2k2l0y9s72sxd-albert-0.14.22/bin/.albert-wrapped
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/wlkazryv4d4jlk2g15c2k2l0y9s72sxd-albert-0.14.22/bin
patching script interpreter paths in /nix/store/wlkazryv4d4jlk2g15c2k2l0y9s72sxd-albert-0.14.22
checking for references to /build in /nix/store/wlkazryv4d4jlk2g15c2k2l0y9s72sxd-albert-0.14.22...
postPatchMkspecs
postPatchMkspecs
/nix/store/wlkazryv4d4jlk2g15c2k2l0y9s72sxd-albert-0.14.22
```
