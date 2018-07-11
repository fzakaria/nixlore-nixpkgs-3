From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] harfbuzz: 1.8.1 -> 1.8.2
Date: Wed, 11 Jul 2018 16:20:14 +0000
Message-ID: <43342.c404229102@nixpkgs.nixlore.dev>
In-Reply-To: <43342@nixpkgs.nixlore.dev>
References: <43342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43342#issuecomment-404229102
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43342&attempt_id=c9679bce-cd01-47fe-ae1e-5e3139047038)

Attempted: harfbuzz

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/l48ahfrr72yi7av3ma6dh2kpki1riarv-harfbuzz-1.8.2-dev
shrinking /nix/store/l48ahfrr72yi7av3ma6dh2kpki1riarv-harfbuzz-1.8.2-dev/bin/hb-shape
shrinking /nix/store/l48ahfrr72yi7av3ma6dh2kpki1riarv-harfbuzz-1.8.2-dev/bin/hb-subset
shrinking /nix/store/l48ahfrr72yi7av3ma6dh2kpki1riarv-harfbuzz-1.8.2-dev/bin/hb-view
shrinking /nix/store/l48ahfrr72yi7av3ma6dh2kpki1riarv-harfbuzz-1.8.2-dev/bin/hb-ot-shape-closure
strip is /nix/store/fzsyclvxz1p2ia83caniy93v8cwarg0j-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/l48ahfrr72yi7av3ma6dh2kpki1riarv-harfbuzz-1.8.2-dev/lib  /nix/store/l48ahfrr72yi7av3ma6dh2kpki1riarv-harfbuzz-1.8.2-dev/bin
patching script interpreter paths in /nix/store/l48ahfrr72yi7av3ma6dh2kpki1riarv-harfbuzz-1.8.2-dev
checking for references to /build in /nix/store/l48ahfrr72yi7av3ma6dh2kpki1riarv-harfbuzz-1.8.2-dev...
/nix/store/wprj8rizmidjkj5bd5kdq2zpg10ynfj2-harfbuzz-1.8.2
```
