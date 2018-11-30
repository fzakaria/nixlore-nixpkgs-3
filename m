From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geoclue2: 2.4.12 -> 2.5.1
Date: Fri, 30 Nov 2018 22:16:09 +0000
Message-ID: <48438.c443356168@nixpkgs.nixlore.dev>
In-Reply-To: <48438@nixpkgs.nixlore.dev>
References: <48438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48438#issuecomment-443356168
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48438&attempt_id=dd1aa27f-9048-4dc5-b8ab-3ea8f1bd0b2e)

Attempted: geoclue2

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/g4nhs6j9akbsx28hkgzzfq4iz9lcgrq7-geoclue-2.5.1-dev
strip is /nix/store/bbla06nbjnpi55x9b3zm945vq1mf5fbh-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/g4nhs6j9akbsx28hkgzzfq4iz9lcgrq7-geoclue-2.5.1-dev/lib
patching script interpreter paths in /nix/store/g4nhs6j9akbsx28hkgzzfq4iz9lcgrq7-geoclue-2.5.1-dev
checking for references to /build/ in /nix/store/g4nhs6j9akbsx28hkgzzfq4iz9lcgrq7-geoclue-2.5.1-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/ww2s5048zlnyp2xs48j0jfspm0hmrpc3-geoclue-2.5.1-devdoc
strip is /nix/store/bbla06nbjnpi55x9b3zm945vq1mf5fbh-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/ww2s5048zlnyp2xs48j0jfspm0hmrpc3-geoclue-2.5.1-devdoc
checking for references to /build/ in /nix/store/ww2s5048zlnyp2xs48j0jfspm0hmrpc3-geoclue-2.5.1-devdoc...
/nix/store/j38kx5s7ps1b1rjs14c2bynvqp81j3pj-geoclue-2.5.1
```
