From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zn_poly: Add darwin support
Date: Tue, 14 Aug 2018 08:15:12 +0000
Message-ID: <45010.c412791789@nixpkgs.nixlore.dev>
In-Reply-To: <45010@nixpkgs.nixlore.dev>
References: <45010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45010#issuecomment-412791789
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45010&attempt_id=f28c6828-117d-4f9c-a756-93726ee7ea0b)

Attempted: zn_poly

Partial log (click to expand)
```
All tests passed.
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/3hkdyvsplk0mppsjk7yc8lbr6m79489l-zn_poly-0.9
shrinking /nix/store/3hkdyvsplk0mppsjk7yc8lbr6m79489l-zn_poly-0.9/lib/libzn_poly.so
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/3hkdyvsplk0mppsjk7yc8lbr6m79489l-zn_poly-0.9/lib
patching script interpreter paths in /nix/store/3hkdyvsplk0mppsjk7yc8lbr6m79489l-zn_poly-0.9
checking for references to /build in /nix/store/3hkdyvsplk0mppsjk7yc8lbr6m79489l-zn_poly-0.9...
/nix/store/3hkdyvsplk0mppsjk7yc8lbr6m79489l-zn_poly-0.9
```
