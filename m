From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nano: 2.9.3 -> 2.9.4
Date: Thu, 08 Mar 2018 22:08:36 +0000
Message-ID: <36573.c371641428@nixpkgs.nixlore.dev>
In-Reply-To: <36573@nixpkgs.nixlore.dev>
References: <36573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36573#issuecomment-371641428
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36573&attempt_id=ffa7a29a-514b-4e77-993a-40024e1a53d5)

Partial log (click to expand)
```
shrinking /nix/store/q9whaylp40ha9gz7w1f027jwxkf4k7mb-nano-2.9.4/bin/nano
gzipping man pages under /nix/store/q9whaylp40ha9gz7w1f027jwxkf4k7mb-nano-2.9.4/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/q9whaylp40ha9gz7w1f027jwxkf4k7mb-nano-2.9.4/bin
patching script interpreter paths in /nix/store/q9whaylp40ha9gz7w1f027jwxkf4k7mb-nano-2.9.4
checking for references to /build in /nix/store/q9whaylp40ha9gz7w1f027jwxkf4k7mb-nano-2.9.4...
shrinking RPATHs of ELF executables and libraries in /nix/store/bn6a8p42fa6xpsa3nq72c2fmcz2wrqmv-nano-2.9.4-info
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/bn6a8p42fa6xpsa3nq72c2fmcz2wrqmv-nano-2.9.4-info
checking for references to /build in /nix/store/bn6a8p42fa6xpsa3nq72c2fmcz2wrqmv-nano-2.9.4-info...
```
