From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apvlv: fix build with gcc7
Date: Fri, 09 Mar 2018 19:55:27 +0000
Message-ID: <36680.c371928071@nixpkgs.nixlore.dev>
In-Reply-To: <36680@nixpkgs.nixlore.dev>
References: <36680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36680#issuecomment-371928071
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36680&attempt_id=ba27c10a-db45-4e75-a7b2-46997cc422fc)

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
Wrapping program /nix/store/8zs5sg4wpbkk56y9kd794j5g6c01rl2k-apvlv-0.1.5/bin/apvlv
shrinking RPATHs of ELF executables and libraries in /nix/store/8zs5sg4wpbkk56y9kd794j5g6c01rl2k-apvlv-0.1.5
shrinking /nix/store/8zs5sg4wpbkk56y9kd794j5g6c01rl2k-apvlv-0.1.5/bin/.apvlv-wrapped
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/8zs5sg4wpbkk56y9kd794j5g6c01rl2k-apvlv-0.1.5/bin
patching script interpreter paths in /nix/store/8zs5sg4wpbkk56y9kd794j5g6c01rl2k-apvlv-0.1.5
checking for references to /build in /nix/store/8zs5sg4wpbkk56y9kd794j5g6c01rl2k-apvlv-0.1.5...
/nix/store/8zs5sg4wpbkk56y9kd794j5g6c01rl2k-apvlv-0.1.5
```
