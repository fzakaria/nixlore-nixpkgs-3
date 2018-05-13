From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] guile: Backport cross fixes
Date: Sun, 13 May 2018 16:05:35 +0000
Message-ID: <40445.c388637498@nixpkgs.nixlore.dev>
In-Reply-To: <40445@nixpkgs.nixlore.dev>
References: <40445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40445#issuecomment-388637498
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40445&attempt_id=3a6f56b3-7f42-4385-8820-9001954ef6ef)

Attempted: guile

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/2wi8ml3il160hfjkrsbk9309mc3nfn01-guile-2.2.3-dev
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/2wi8ml3il160hfjkrsbk9309mc3nfn01-guile-2.2.3-dev/lib
patching script interpreter paths in /nix/store/2wi8ml3il160hfjkrsbk9309mc3nfn01-guile-2.2.3-dev
checking for references to /build in /nix/store/2wi8ml3il160hfjkrsbk9309mc3nfn01-guile-2.2.3-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/c07rwcki6366xb0yjk2yj8p6z4gh9mka-guile-2.2.3-info
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/c07rwcki6366xb0yjk2yj8p6z4gh9mka-guile-2.2.3-info
checking for references to /build in /nix/store/c07rwcki6366xb0yjk2yj8p6z4gh9mka-guile-2.2.3-info...
/nix/store/pklgj3zc6f19am70izcyfgwl88xhl6l1-guile-2.2.3
```
